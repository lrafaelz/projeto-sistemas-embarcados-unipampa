-- Quartus II VHDL Template
-- Four-State Moore State Machine

-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes.  (State
-- transitions are synchronous.)

library ieee;
use ieee.std_logic_1164.all;

entity SqrtPC is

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

end entity;

architecture rtl of SqrtPC is

	-- Build an enumerated type for the state machine
	type state_type is (Init, IncR, IncD, IncS, AddSD, Final);

	-- Register to hold the current state
	signal state   : state_type;

begin

	-- Logic to advance to the next state
	process (clk)
	begin
		if (rising_edge(clk)) then
		   if(Reset = '1')then
				state <= Init;
			else
				case state is
					when Init=>
						state <= IncR;
					when IncR=>
						state <= IncD;
					when IncD=>
						state <= IncS;
					when IncS=>
						state <= AddSD;
					when AddSD=>
						if (t = '0') then
							state <= IncR;
						else
							state <= Final;
						end if;
					when Final=>
						state <= Final;
				end case;
			end if;
		end if;
	end process;

	-- Output depends solely on the current state
	process (state)
	begin
		case state is
			when Init =>
				en_r	 <= '1';
				en_d	 <= '1';
				en_s	 <= '1';
				rst	 <= '1';
				M1ctrl <= "00";
				M2ctrl <= "00";
			when IncR =>
				en_r	 <= '1';
				en_d	 <= '0';
				en_s	 <= '0';
				rst	 <= '0';
				M1ctrl <= "10";
				M2ctrl <= "10";
			when IncD =>
				en_r	 <= '0';
				en_d	 <= '1';
				en_s	 <= '0';
				rst	 <= '0';
				M1ctrl <= "01";
				M2ctrl <= "00";
			when IncS =>
				en_r	 <= '0';
				en_d	 <= '0';
				en_s	 <= '1';
				rst	 <= '0';
				M1ctrl <= "00";
				M2ctrl <= "01";
			when AddSD =>
				en_r	 <= '0';
				en_d	 <= '0';
				en_s	 <= '1';
				rst	 <= '0';
				M1ctrl <= "01";
				M2ctrl <= "01";
			when Final =>
				en_r	 <= '0';
				en_d	 <= '0';
				en_s	 <= '0';
				rst	 <= '0';
				M1ctrl <= "00";
				M2ctrl <= "00";
		end case;
	end process;

end rtl;
