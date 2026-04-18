-- ============================================================
-- Lab 2 - Testbench: Half Adder, Full Adder, 4-Bit Adder
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Tests all three adder components with known input/output pairs.
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adder_tb is
end adder_tb;

architecture Behavioral of adder_tb is

    -- Half Adder
    component half_adder
        Port (A, B : in STD_LOGIC; Sum, Carry : out STD_LOGIC);
    end component;

    -- Full Adder
    component full_adder
        Port (A, B, Carry_In : in STD_LOGIC; Sum, Carry_Out : out STD_LOGIC);
    end component;

    -- 4-Bit Adder
    component adder_4bit
        Port (SW : in STD_LOGIC_VECTOR(7 downto 0); LD : out STD_LOGIC_VECTOR(4 downto 0));
    end component;

    -- Half adder signals
    signal ha_a, ha_b, ha_sum, ha_carry : STD_LOGIC := '0';

    -- Full adder signals
    signal fa_a, fa_b, fa_cin, fa_sum, fa_cout : STD_LOGIC := '0';

    -- 4-bit adder signals
    signal sw : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal ld : STD_LOGIC_VECTOR(4 downto 0);

begin

    -- Instantiate all components
    UUT_HA: half_adder  port map (A => ha_a, B => ha_b, Sum => ha_sum, Carry => ha_carry);
    UUT_FA: full_adder  port map (A => fa_a, B => fa_b, Carry_In => fa_cin, Sum => fa_sum, Carry_Out => fa_cout);
    UUT_4B: adder_4bit  port map (SW => sw, LD => ld);

    stim_proc: process
    begin

        -- =====================
        -- Half Adder Tests
        -- =====================
        report "--- Half Adder Tests ---" severity NOTE;

        ha_a <= '0'; ha_b <= '0'; wait for 10 ns;
        assert (ha_sum = '0' and ha_carry = '0') report "HA FAIL: 0+0" severity ERROR;

        ha_a <= '0'; ha_b <= '1'; wait for 10 ns;
        assert (ha_sum = '1' and ha_carry = '0') report "HA FAIL: 0+1" severity ERROR;

        ha_a <= '1'; ha_b <= '0'; wait for 10 ns;
        assert (ha_sum = '1' and ha_carry = '0') report "HA FAIL: 1+0" severity ERROR;

        ha_a <= '1'; ha_b <= '1'; wait for 10 ns;
        assert (ha_sum = '0' and ha_carry = '1') report "HA FAIL: 1+1" severity ERROR;

        report "Half Adder: All tests passed!" severity NOTE;

        -- =====================
        -- Full Adder Tests
        -- =====================
        report "--- Full Adder Tests ---" severity NOTE;

        fa_a <= '0'; fa_b <= '0'; fa_cin <= '0'; wait for 10 ns;
        assert (fa_sum = '0' and fa_cout = '0') report "FA FAIL: 0+0+0" severity ERROR;

        fa_a <= '1'; fa_b <= '1'; fa_cin <= '0'; wait for 10 ns;
        assert (fa_sum = '0' and fa_cout = '1') report "FA FAIL: 1+1+0" severity ERROR;

        fa_a <= '1'; fa_b <= '1'; fa_cin <= '1'; wait for 10 ns;
        assert (fa_sum = '1' and fa_cout = '1') report "FA FAIL: 1+1+1" severity ERROR;

        fa_a <= '0'; fa_b <= '1'; fa_cin <= '1'; wait for 10 ns;
        assert (fa_sum = '0' and fa_cout = '1') report "FA FAIL: 0+1+1" severity ERROR;

        report "Full Adder: All tests passed!" severity NOTE;

        -- =====================
        -- 4-Bit Adder Tests
        -- =====================
        report "--- 4-Bit Adder Tests ---" severity NOTE;

        -- A=0101(5), B=0011(3) -> Sum=1000(8), Carry=0
        sw <= "00110101"; wait for 10 ns;
        assert ld = "01000" report "4BIT FAIL: 5+3" severity ERROR;

        -- A=1111(15), B=0001(1) -> Sum=0000(0), Carry=1
        sw <= "00011111"; wait for 10 ns;
        assert ld = "10000" report "4BIT FAIL: 15+1" severity ERROR;

        -- A=1010(10), B=0110(6) -> Sum=0000(0), Carry=1
        sw <= "01101010"; wait for 10 ns;
        assert ld = "10000" report "4BIT FAIL: 10+6" severity ERROR;

        -- A=0000(0), B=0000(0) -> Sum=0000(0), Carry=0
        sw <= "00000000"; wait for 10 ns;
        assert ld = "00000" report "4BIT FAIL: 0+0" severity ERROR;

        -- A=0111(7), B=0111(7) -> Sum=1110(14), Carry=0
        sw <= "01110111"; wait for 10 ns;
        assert ld = "01110" report "4BIT FAIL: 7+7" severity ERROR;

        report "4-Bit Adder: All tests passed!" severity NOTE;
        report "=== ALL ADDER TESTS COMPLETE ===" severity NOTE;
        wait;

    end process;

end Behavioral;
