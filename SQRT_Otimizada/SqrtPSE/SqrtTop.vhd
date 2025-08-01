-- Quartus II VHDL Template
-- Single port RAM with single read/write address 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity SqrtTop is

	generic 
	(
		DATA_WIDTH_TOP : natural := 8
	);

	port 
	(
		clk_top	: in std_logic;
		reset_top	: in std_logic;
		x_top  	: in std_logic_vector((DATA_WIDTH_TOP -1) downto 0);
		r_top    : out std_logic_vector((DATA_WIDTH_TOP -1) downto 0);
		t_top		: out std_logic
	);

end entity;

architecture rtl of SqrtTop is
signal		en_r_conn	:  std_logic;
signal		en_d_conn	:  std_logic;
signal		en_s_conn	:  std_logic;
signal		t_conn, rst_conn	:  std_logic;

		
signal		M1ctrl_conn:  std_logic_vector(1 downto 0);
signal		M2ctrl_conn:  std_logic_vector(1 downto 0);

component SqrtPC is

	port(
		clk	 : in	std_logic;
		Reset	 : in	std_logic;
		t	    : in	std_logic;
		en_r	 : out std_logic;
		en_d	 : out std_logic;
		en_s	 : out std_logic;
		rst	 : out std_logic;
		M1ctrl : out std_logic_vector(1 downto 0);
		M2ctrl : out std_logic_vector(1 downto 0)
	);

end component;
	
component SqrtPO is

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

end component;

	
begin

PC_inst: SqrtPC port map(
			clk	 => clk_top,
			Reset	 => reset_top,
			t	    => t_conn,
			en_r	 => en_r_conn,
			en_d	 => en_d_conn,
			en_s	 => en_s_conn,
			rst	 => rst_conn,
			M1ctrl => M1ctrl_conn,
			M2ctrl => M2ctrl_conn
			);	

PO_inst: SqrtPO generic map(
			DATA_WIDTH => DATA_WIDTH_TOP
			)

			port map(
			clk	=> clk_top,
			rst	=> rst_conn,
			en_r	=> en_r_conn,
			en_d	=> en_d_conn,
			en_s	=> en_s_conn,	
			M1ctrl=> M1ctrl_conn,
			M2ctrl=> M2ctrl_conn,
			x  	=> x_top,
			t		=> t_conn,
			rOut  => r_top
			);

t_top <=  t_conn;

end rtl;
