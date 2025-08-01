-- Quartus II VHDL Template
-- Single port RAM with single read/write address 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sqrt_PO is

	generic 
	(
		DATA_WIDTH : natural := 8
	);

	port 
	(
		clk	: in std_logic;
		rst	: in std_logic;
		x  	: in std_logic_vector((DATA_WIDTH -1) downto 0);
		tOut		: out std_logic;
		rOut		: out std_logic_vector((DATA_WIDTH -1) downto 0)
	);

end entity;

architecture rtl of sqrt_PO is

	
signal r, d, s: signed((DATA_WIDTH -1) downto 0):= (others => '0');
signal r1, r2, r3: signed((DATA_WIDTH -1) downto 0):= (others => '0');
signal s1, s2: signed((DATA_WIDTH -1) downto 0):= (others => '0');

signal t: std_logic;

signal AddR, AddD, AddS, AddSD, SubOut: signed((DATA_WIDTH -1) downto 0);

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
        r <= AddR;
        d <= AddD;
        s <= AddS;
        r1 <= AddR;
        s1 <= AddS;

        r2<= r1;
        s2<= AddSD;

        r3 <= r2;
        t <= SubOut(DATA_WIDTH - 1);
			end if;
		end if;
	end process;

  AddR <= r + one;
  AddD <= d + two;
  AddS <= s + one;

  AddSD <= s1 + d;

  SubOut <= signed(x) - s2;

  tOut <= t;
  rOut <= std_logic_vector(r3);
	
	
end rtl;
