-- ============================================================
-- Lab 1 - Testbench: SOP Boolean Function
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Exhaustively tests all 16 input combinations (0000-1111)
--   and verifies the output matches the expected truth table.
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sop_function_tb is
end sop_function_tb;

architecture Behavioral of sop_function_tb is

    component sop_function
        Port (
            a : in  STD_LOGIC;
            b : in  STD_LOGIC;
            c : in  STD_LOGIC;
            d : in  STD_LOGIC;
            f : out STD_LOGIC
        );
    end component;

    signal a, b, c, d : STD_LOGIC := '0';
    signal f           : STD_LOGIC;

    -- Expected outputs for rows 0-15
    type expected_array is array (0 to 15) of STD_LOGIC;
    constant EXPECTED : expected_array := (
        '1', '0', '1', '1',   -- rows 0-3
        '0', '0', '0', '0',   -- rows 4-7
        '1', '1', '1', '1',   -- rows 8-11
        '0', '0', '0', '0'    -- rows 12-15
    );

begin

    uut: sop_function
        port map (a => a, b => b, c => c, d => d, f => f);

    stim_proc: process
        variable idx : integer;
        variable vec : std_logic_vector(3 downto 0);
    begin
        -- Test all 16 combinations
        for i in 0 to 15 loop
            vec := std_logic_vector(to_unsigned(i, 4));
            a   <= vec(3);
            b   <= vec(2);
            c   <= vec(1);
            d   <= vec(0);
            wait for 10 ns;

            assert f = EXPECTED(i)
                report "FAIL at row " & integer'image(i) &
                       ": expected " & STD_LOGIC'image(EXPECTED(i)) &
                       " got " & STD_LOGIC'image(f)
                severity ERROR;
        end loop;

        report "All 16 test cases passed!" severity NOTE;
        wait;
    end process;

end Behavioral;
