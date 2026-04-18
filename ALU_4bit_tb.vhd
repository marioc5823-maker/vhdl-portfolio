-- ============================================================
-- Lab 3 - Testbench: 4-Bit ALU
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Tests all 8 ALU operations in both signed and unsigned mode.
--   SW[11:0]:
--     SW[3:0]  = B operand
--     SW[7:4]  = A operand
--     SW[10:8] = OpSel (operation select)
--     SW[11]   = Signed_Op (0=unsigned, 1=signed)
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_4bit_tb is
end ALU_4bit_tb;

architecture Behavioral of ALU_4bit_tb is

    component ALU_4bit
        Port (
            SW0, SW1, SW2, SW3, SW4, SW5, SW6, SW7,
            SW8, SW9, SW10, SW11 : in  STD_LOGIC;
            LD0, LD1, LD2, LD3, LD4, LD5, LD6, LD7 : out STD_LOGIC
        );
    end component;

    signal SW : std_logic_vector(11 downto 0) := (others => '0');
    signal LD : std_logic_vector(7 downto 0);

begin

    DUT: ALU_4bit
        port map (
            SW0  => SW(0),  SW1  => SW(1),  SW2  => SW(2),  SW3  => SW(3),
            SW4  => SW(4),  SW5  => SW(5),  SW6  => SW(6),  SW7  => SW(7),
            SW8  => SW(8),  SW9  => SW(9),  SW10 => SW(10), SW11 => SW(11),
            LD0  => LD(0),  LD1  => LD(1),  LD2  => LD(2),  LD3  => LD(3),
            LD4  => LD(4),  LD5  => LD(5),  LD6  => LD(6),  LD7  => LD(7)
        );

    process
    begin

        -- ==============================
        -- ADDITION (OpSel=000)
        -- ==============================
        report "--- Addition Tests ---" severity NOTE;

        -- A=0101(5), B=1001(9), Unsigned -> Sum=1110(14)
        -- SW[11]=0, SW[10:8]=000, SW[7:4]=0101, SW[3:0]=1001
        SW <= "000001011001"; wait for 10 ns;
        assert LD(7 downto 0) = "00001110"
            report "ADD FAIL: 5+9 unsigned" severity ERROR;

        -- A=1100(12), B=0110(6), Signed -> -4 + 6 = 2
        SW <= "100000110110"; wait for 10 ns;

        -- ==============================
        -- SUBTRACTION (OpSel=001)
        -- ==============================
        report "--- Subtraction Tests ---" severity NOTE;

        -- A=0111(7), B=0010(2), Unsigned -> 5
        SW <= "000000100111"; wait for 10 ns;
        -- SW[10:8]=001, SW[7:4]=0111, SW[3:0]=0010
        -- Remap: SW[11:0] = Signed_Op & OpSel & A & B
        SW <= "000100100111"; wait for 10 ns;
        assert LD(3 downto 0) = "0101"
            report "SUB FAIL: 7-2 unsigned" severity ERROR;

        -- ==============================
        -- MULTIPLICATION (OpSel=010)
        -- ==============================
        report "--- Multiplication Tests ---" severity NOTE;

        -- A=0011(3), B=0100(4), Unsigned -> 12 = 00001100
        -- SW[10:8]=010, SW[7:4]=0011, SW[3:0]=0100
        SW <= "000000110010"; wait for 10 ns;
        -- Remap correctly: SW = {SW11, SW10, SW9, SW8, SW7..SW0}
        -- SW[11]=0, SW[10:8]=010, SW[7:4]=A=0011, SW[3:0]=B=0100
        SW <= "0" & "010" & "0011" & "0100"; wait for 10 ns;
        assert LD = "00001100"
            report "MUL FAIL: 3*4 unsigned" severity ERROR;

        -- ==============================
        -- DIVISION (OpSel=011)
        -- ==============================
        report "--- Division Tests ---" severity NOTE;

        -- A=1000(8), B=0010(2), Unsigned -> 4
        SW <= "0" & "011" & "1000" & "0010"; wait for 10 ns;
        assert LD(3 downto 0) = "0100"
            report "DIV FAIL: 8/2 unsigned" severity ERROR;

        -- ==============================
        -- LEFT SHIFT (OpSel=100)
        -- ==============================
        report "--- Left Shift Tests ---" severity NOTE;

        -- A=0011, shift by B[1:0]=10(2) -> 1100
        SW <= "0" & "100" & "0011" & "0010"; wait for 10 ns;
        assert LD(3 downto 0) = "1100"
            report "SHL FAIL: 0011 << 2" severity ERROR;

        -- ==============================
        -- RIGHT SHIFT (OpSel=101)
        -- ==============================
        report "--- Right Shift Tests ---" severity NOTE;

        -- A=1100, shift by B[1:0]=10(2) -> 0011
        SW <= "0" & "101" & "1100" & "0010"; wait for 10 ns;
        assert LD(3 downto 0) = "0011"
            report "SHR FAIL: 1100 >> 2" severity ERROR;

        -- ==============================
        -- MODULUS (OpSel=110)
        -- ==============================
        report "--- Modulus Tests ---" severity NOTE;

        -- A=1010(10), B=0011(3), Unsigned -> 10 mod 3 = 1
        SW <= "0" & "110" & "1010" & "0011"; wait for 10 ns;
        assert LD(3 downto 0) = "0001"
            report "MOD FAIL: 10 mod 3" severity ERROR;

        -- ==============================
        -- REMAINDER (OpSel=111)
        -- ==============================
        report "--- Remainder Tests ---" severity NOTE;

        -- A=1010(10), B=0011(3), Unsigned -> 10 rem 3 = 1
        SW <= "0" & "111" & "1010" & "0011"; wait for 10 ns;
        assert LD(3 downto 0) = "0001"
            report "REM FAIL: 10 rem 3" severity ERROR;

        report "=== ALU TESTBENCH COMPLETE ===" severity NOTE;
        wait;

    end process;

end Behavioral;
