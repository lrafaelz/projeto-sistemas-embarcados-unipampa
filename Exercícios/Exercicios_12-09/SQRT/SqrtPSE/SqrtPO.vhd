-- Quartus II VHDL Template
-- Single port RAM with single read/write address 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity SqrtPO is

	generic 
	(
		DATA_WIDTH : natural := 8
	);

	port 
	(
		clk	: in std_logic;
		rst	: in std_logic;
		en_r	: in std_logic;
		en_d	: in std_logic;
		en_s	: in std_logic;
		
		M1ctrl: in std_logic_vector(1 downto 0);
		M2ctrl: in std_logic_vector(1 downto 0);
		x  	: in std_logic_vector((DATA_WIDTH -1) downto 0);
		t		: out std_logic;
		
		-- Sinais introduzidos para visualizar os reais valores registradores durante a simulação:
		
		rOut 	: out std_logic_vector((DATA_WIDTH -1) downto 0)
--		dOut 	: out std_logic_vector((DATA_WIDTH -1) downto 0);
--		sOut 	: out std_logic_vector((DATA_WIDTH -1) downto 0);
		
		-- Sinais introduzidos para visualizar os reais valores registradores durante a simulação:
		
--		m1Out 	: out std_logic_vector((DATA_WIDTH -1) downto 0);
--		m2Out 	: out std_logic_vector((DATA_WIDTH -1) downto 0);
						
		-- Sinais introduzidos para criar uma previsão de comportamento para os registradores:
		
--		r_prev 	: in std_logic_vector((DATA_WIDTH -1) downto 0);
--		d_prev  	: in std_logic_vector((DATA_WIDTH -1) downto 0);
--		s_prev  	: in std_logic_vector((DATA_WIDTH -1) downto 0);
		
		-- Sinal introduzido para criar uma previsão de comportamento para o estado em cada ciclo-
		
--		State : in std_logic_vector(3 downto 0)
		
	);

end entity;

architecture rtl of SqrtPO is

	
signal r, d, s, outAdder, outSub, mux1Out, mux2Out: signed((DATA_WIDTH -1) downto 0);

constant one: signed((DATA_WIDTH -1) downto 0):= (0=>'1', others => '0');

constant two: signed((DATA_WIDTH -1) downto 0):= (1=>'1', others => '0');

constant four: signed((DATA_WIDTH -1) downto 0):= (2=>'1', others => '0');

	
begin

	process(clk)
	begin
		if (rising_edge(clk)) then
			if (rst = '1') then
				r <= one;
				d <= two;
				s <= four;
			else
				
				
				if (en_r = '1') then
					r <= outAdder;
				end if;
				if (en_d = '1') then
					d <= outAdder;
				end if;
				if (en_s = '1') then
					s <= outAdder;
				end if;	
			end if;
		end if;
	end process;

	mux1Out <= r when M1ctrl = "10" else	
				  d when M1ctrl = "01" else
				  one;

	

	mux2Out <= one when M2ctrl = "10" else	
				  s when M2ctrl = "01" else
				  two;
				  
	outAdder <= mux1Out + mux2Out;
	
--	m1Out <= std_logic_vector(mux1Out);
--	m2Out <= std_logic_vector(mux2Out);
	
	outSub <= signed(x) - outAdder;
	
	rOut <= std_logic_vector(r);
--	dOut <= std_logic_vector(d);
--	sOut <= std_logic_vector(s);
	
	t <= outSub(DATA_WIDTH - 1);
end rtl;
