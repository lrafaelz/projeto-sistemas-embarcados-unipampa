library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sqrt_tb is
		generic(
		  DATA_WIDTH_TB : natural := 8
		);

end entity;

architecture rtl of sqrt_tb is

component sqrt_PO is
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
end component;




 signal rst_tb: std_logic;
 signal clk_tb: std_logic:= '0';
 signal t_tb: std_logic;
 signal x_tb: std_logic_vector((DATA_WIDTH_TB-1) downto 0):= (3|2|1 => '1', others => '0');
 signal	r_tb: std_logic_vector((DATA_WIDTH_TB-1) downto 0);
 
 constant periodoClock : time := 10 ns;

begin

  PO_inst: sqrt_PO generic map(
			DATA_WIDTH => DATA_WIDTH_TB
			)

			port map(
			clk	=> clk_tb,
			rst	=> rst_tb,
			x  	=> x_tb,
			tOut		=> t_tb,
			rOut  => r_tb
			);

  clk_tb <= not clk_tb after periodoClock/2;
  
  rst_tb <= '1', '0' after 20 ns;
  
  dut: sqrt_PO port map(clk => clk_tb, rst => rst_tb, x => x_tb, rOut => r_tb, tOut => t_tb);



end rtl;