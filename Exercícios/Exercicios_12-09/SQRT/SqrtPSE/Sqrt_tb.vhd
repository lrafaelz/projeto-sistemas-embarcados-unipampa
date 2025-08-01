library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Sqrt_tb is
		generic(
		  DATA_WIDTH_TB : natural := 8
		);

end entity;

architecture rtl of Sqrt_tb is

component SqrtTop is
	generic
	(
		DATA_WIDTH_TOP : natural := 8
	);

	port 
	(
		clk_Top: in std_logic;
		reset_Top: in std_logic;
		x_Top: in std_logic_vector((DATA_WIDTH_TOP-1) downto 0);
		r_Top: out std_logic_vector((DATA_WIDTH_TOP-1) downto 0);
		t_Top: out std_logic
	);
end component;


 signal reset_tb: std_logic;
 signal clk_tb: std_logic:= '0';
 signal t_tb: std_logic;
 signal x_tb: std_logic_vector((DATA_WIDTH_TB-1) downto 0):= (3|2|1 => '1', others => '0');
 signal	r_tb: std_logic_vector((DATA_WIDTH_TB-1) downto 0);
 
 constant periodoClock : time := 10 ns;

begin

  clk_tb <= not clk_tb after periodoClock/2;
  
  reset_tb <= '1', '0' after 20 ns;
  
  dut: SqrtTop port map(clk_Top => clk_tb, reset_Top => reset_tb, x_Top => x_tb, r_Top => r_tb, t_Top => t_tb);



end rtl;