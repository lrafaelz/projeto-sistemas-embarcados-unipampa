-- Quartus II VHDL Template
-- Unsigned Adder

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity FirstQsys is

	generic
	(
		DATA_WIDTH : natural := 8
	);

	port (
		clk_clk       : in  std_logic                    := '0';
		reset_reset_n : in  std_logic                    := '0';
		btn_export    : in  std_logic_vector(3 downto 0) := (others => '0');
		leds_export   : out std_logic_vector(3 downto 0)
	);

end entity;

architecture rtl of FirstQsys is

component MySoC is
	port (
		clk_clk       : in  std_logic                    := '0';             --   clk.clk
		reset_reset_n : in  std_logic                    := '0';             -- reset.reset_n
		btn_export    : in  std_logic_vector(3 downto 0) := (others => '0'); --   btn.export
		leds_export   : out std_logic_vector(3 downto 0)                     --  leds.export
	);
end component MySoC;

begin


end rtl;
