library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity SqrtPO is
    generic (
        DATA_WIDTH : natural := 8
    );
    port (
        clk     : in std_logic;
        rst     : in std_logic;
        en_r    : in std_logic;
        en_d    : in std_logic;
        en_s    : in std_logic;
        M1ctrl  : in std_logic_vector(1 downto 0);
        M2ctrl  : in std_logic_vector(1 downto 0);
        x       : in std_logic_vector((DATA_WIDTH -1) downto 0);
        t       : out std_logic;
        rOut    : out std_logic_vector((DATA_WIDTH -1) downto 0)
    );
end entity;

architecture rtl of SqrtPO is
    signal r, d, s : unsigned((DATA_WIDTH -1) downto 0);
    -- Adição de outAdder4 para cálculo paralelo de r + 1
    signal outAdder1, outAdder2, outAdder3, outAdder4 : signed((DATA_WIDTH -1) downto 0);
    signal mux1Out, mux2Out : signed((DATA_WIDTH -1) downto 0);
    signal outSub1 : signed(DATA_WIDTH downto 0);
    -- Adição de outComp para comparação paralela
    signal outComp : std_logic;

    constant one  : signed((DATA_WIDTH -1) downto 0) := to_signed(1, DATA_WIDTH);
    constant two  : signed((DATA_WIDTH -1) downto 0) := to_signed(2, DATA_WIDTH);
    constant four : signed((DATA_WIDTH -1) downto 0) := to_signed(4, DATA_WIDTH);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                r <= one;
                d <= two;
                s <= four;
            else
                if en_r = '1' then
                  -- Atualização condicional de r baseada no resultado do comparador
                    if outComp = '1' then
                        r <= outAdder1;
                    end if;
                end if;
                if en_d = '1' then
                    d <= outAdder2;
                end if;
                if en_s = '1' then
                    s <= outAdder3;
                end if;    
            end if;
        end if;
    end process;

    -- Multiplexadores paralelos
    mux1Out <= r when M1ctrl = "10" else
               d when M1ctrl = "01" else
               one;

    mux2Out <= one when M2ctrl = "10" else    
               s when M2ctrl = "01" else
               two;

    -- Somadores paralelos
    outAdder1 <= mux1Out + mux2Out;
    outAdder2 <= d + two;
    outAdder3 <= s + four;
    outAdder4 <= r + one;

    -- Subtrator paralelo
    outSub1 <= signed('0' & unsigned(x)) - signed('0' & outAdder1);

    -- Comparador paralelo
    outComp <= '1' when outSub1 >= 0 else '0';

    -- Saídas | Seleção paralela do próximo valor de r
    rOut <= std_logic_vector(outAdder4) when outComp = '1' else std_logic_vector(r);
    t <= outComp;
end rtl;
