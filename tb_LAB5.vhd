-- ============================================================
-- Lab 5 - Testbench: FSM Sequence Detector
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Tests the sequence detector FSM using seq="1011".
--   Sends the correct sequence, then an incorrect one,
--   then the correct sequence again to verify detection.
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_LAB5 is
end tb_LAB5;

architecture Behavioral of tb_LAB5 is

    component LAB5
        port(
            clk   : in  std_logic;
            reset : in  std_logic;
            w     : in  std_logic;
            seq   : in  std_logic_vector(3 downto 0);
            z     : out std_logic
        );
    end component;

    signal clk   : std_logic := '0';
    signal reset : std_logic := '0';
    signal w     : std_logic := '0';
    signal seq   : std_logic_vector(3 downto 0) := "1011";  -- target = 1011
    signal z     : std_logic;

    constant CLK_PERIOD : time := 10 ns;

begin

    uut: LAB5
        port map (
            clk   => clk,
            reset => reset,
            w     => w,
            seq   => seq,
            z     => z
        );

    -- Clock generation
    clk_process: process
    begin
        while true loop
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Stimulus
    stim_proc: process
    begin

        -- ============================
        -- Reset the FSM
        -- ============================
        reset <= '1';
        wait for 2 * CLK_PERIOD;
        reset <= '0';
        wait for CLK_PERIOD;

        -- ============================
        -- Test 1: Send incorrect sequence first
        -- Sending: 1-0-0-1 (wrong, not 1011)
        -- ============================
        report "--- Test 1: Wrong sequence 1001 ---" severity NOTE;
        w <= '1'; wait for CLK_PERIOD;   -- seq bit 1
        w <= '0'; wait for CLK_PERIOD;   -- seq bit 0 (wrong, expected 0)
        w <= '0'; wait for CLK_PERIOD;   -- seq bit 1 (wrong)
        w <= '1'; wait for CLK_PERIOD;   -- seq bit 1
        wait for CLK_PERIOD;

        assert z = '0'
            report "FAIL: z should be 0 for wrong sequence" severity ERROR;
        report "Test 1 passed: no detection on wrong sequence" severity NOTE;

        -- ============================
        -- Test 2: Send correct sequence 1011
        -- ============================
        report "--- Test 2: Correct sequence 1011 ---" severity NOTE;
        w <= '1'; wait for CLK_PERIOD;   -- matches seq(3)='1'
        w <= '0'; wait for CLK_PERIOD;   -- matches seq(2)='0'
        w <= '1'; wait for CLK_PERIOD;   -- matches seq(1)='1'
        w <= '1'; wait for CLK_PERIOD;   -- matches seq(0)='1'
        wait for CLK_PERIOD;

        assert z = '1'
            report "FAIL: z should be 1 after correct sequence 1011" severity ERROR;
        report "Test 2 passed: sequence 1011 detected!" severity NOTE;

        -- ============================
        -- Test 3: Verify z goes low again
        -- ============================
        wait for CLK_PERIOD;
        assert z = '0'
            report "FAIL: z should return to 0 after detection" severity ERROR;
        report "Test 3 passed: z returned to 0" severity NOTE;

        -- ============================
        -- Test 4: Send correct sequence again
        -- ============================
        report "--- Test 4: Second detection of 1011 ---" severity NOTE;
        w <= '1'; wait for CLK_PERIOD;
        w <= '0'; wait for CLK_PERIOD;
        w <= '1'; wait for CLK_PERIOD;
        w <= '1'; wait for CLK_PERIOD;
        wait for CLK_PERIOD;

        assert z = '1'
            report "FAIL: z should be 1 on second detection" severity ERROR;
        report "Test 4 passed: second detection successful!" severity NOTE;

        -- ============================
        -- Test 5: Reset during sequence
        -- ============================
        report "--- Test 5: Reset mid-sequence ---" severity NOTE;
        w <= '1'; wait for CLK_PERIOD;   -- S0 -> S1
        w <= '0'; wait for CLK_PERIOD;   -- S1 -> S2
        reset <= '1'; wait for CLK_PERIOD;
        reset <= '0'; wait for CLK_PERIOD;
        -- After reset, should be back at S0
        w <= '1'; wait for CLK_PERIOD;
        w <= '0'; wait for CLK_PERIOD;
        w <= '1'; wait for CLK_PERIOD;
        w <= '1'; wait for CLK_PERIOD;
        wait for CLK_PERIOD;

        assert z = '1'
            report "FAIL: detection should work after reset" severity ERROR;
        report "Test 5 passed: detection works after reset" severity NOTE;

        report "=== ALL LAB5 TESTS COMPLETE ===" severity NOTE;
        wait;

    end process;

end Behavioral;
