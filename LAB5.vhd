-- ============================================================
-- Lab 5 - FSM Sequence Detector
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Detects a user-defined 4-bit sequence using a Mealy/Moore FSM.
--   The sequence to detect is provided via the 'seq' input.
--   Output z goes HIGH for one clock cycle when the sequence is matched.
--
--   State Table:
--   State | Next(w=0) | Next(w=1) | Output z
--   S0    | S0        | S1        | 0
--   S1    | S0        | S2        | 0
--   S2    | S3        | S2        | 0
--   S3    | S0        | S4        | 0
--   S4    | S0        | S1        | 1  (detection!)
--
--   Inputs:
--     clk   - system clock
--     reset - synchronous reset (active high)
--     w     - serial input bit
--     seq   - 4-bit target sequence (seq[3] is MSB / first bit)
--   Output:
--     z     - HIGH for one cycle when sequence detected
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LAB5 is
    port(
        clk   : in  std_logic;
        reset : in  std_logic;
        w     : in  std_logic;
        seq   : in  std_logic_vector(3 downto 0);
        z     : out std_logic
    );
end LAB5;

architecture Behavioral of LAB5 is

    type state_type is (S0, S1, S2, S3, S4);
    signal state      : state_type := S0;
    signal next_state : state_type := S0;

begin

    -- Sequential: state register
    process(clk, reset)
    begin
        if reset = '1' then
            state <= S0;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Combinational: next state logic and output
    process(state, w, seq)
    begin
        z <= '0';   -- default output

        case state is
            when S0 =>
                if w = seq(3) then next_state <= S1; else next_state <= S0; end if;

            when S1 =>
                if w = seq(2) then next_state <= S2; else next_state <= S0; end if;

            when S2 =>
                if w = seq(1) then next_state <= S3; else next_state <= S0; end if;

            when S3 =>
                if w = seq(0) then next_state <= S4; else next_state <= S0; end if;

            when S4 =>
                z          <= '1';     -- sequence detected
                next_state <= S0;      -- reset to start

        end case;
    end process;

end Behavioral;
