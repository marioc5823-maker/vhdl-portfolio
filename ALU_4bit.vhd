-- ============================================================
-- Lab 3 - 4-Bit ALU
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   A 4-bit ALU supporting 8 operations selected by SW[10:8].
--   Inputs A = SW[7:4], B = SW[3:0]
--   SW11 selects signed (1) or unsigned (0) arithmetic
--   Output on LD[7:0]
--
--   OpSel | Operation
--   000   | Addition
--   001   | Subtraction
--   010   | Multiplication
--   011   | Division
--   100   | Left Shift  (by B[1:0] bits)
--   101   | Right Shift (by B[1:0] bits)
--   110   | Modulus
--   111   | Remainder
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_4bit is
    Port (
        SW0  : in STD_LOGIC;
        SW1  : in STD_LOGIC;
        SW2  : in STD_LOGIC;
        SW3  : in STD_LOGIC;
        SW4  : in STD_LOGIC;
        SW5  : in STD_LOGIC;
        SW6  : in STD_LOGIC;
        SW7  : in STD_LOGIC;
        SW8  : in STD_LOGIC;
        SW9  : in STD_LOGIC;
        SW10 : in STD_LOGIC;
        SW11 : in STD_LOGIC;
        LD0  : out STD_LOGIC;
        LD1  : out STD_LOGIC;
        LD2  : out STD_LOGIC;
        LD3  : out STD_LOGIC;
        LD4  : out STD_LOGIC;
        LD5  : out STD_LOGIC;
        LD6  : out STD_LOGIC;
        LD7  : out STD_LOGIC
    );
end ALU_4bit;

architecture Behavioral of ALU_4bit is

    signal A, B       : STD_LOGIC_VECTOR(3 downto 0);
    signal ALU_Sel    : STD_LOGIC_VECTOR(2 downto 0);
    signal Signed_Op  : STD_LOGIC;
    signal Result     : STD_LOGIC_VECTOR(7 downto 0);

begin

    A         <= SW7 & SW6 & SW5 & SW4;
    B         <= SW3 & SW2 & SW1 & SW0;
    ALU_Sel   <= SW10 & SW9 & SW8;
    Signed_Op <= SW11;

    process(A, B, ALU_Sel, Signed_Op)
        variable A_s, B_s          : signed(3 downto 0);
        variable A_u, B_u          : unsigned(3 downto 0);
        variable temp_result_s     : signed(7 downto 0);
        variable temp_result_u     : unsigned(7 downto 0);
        variable shift_amt         : integer range 0 to 3;
        variable temp_shift        : std_logic_vector(3 downto 0);
    begin
        A_s        := signed(A);
        B_s        := signed(B);
        A_u        := unsigned(A);
        B_u        := unsigned(B);
        temp_result_s := (others => '0');
        temp_result_u := (others => '0');
        shift_amt  := to_integer(unsigned(B(1 downto 0)));
        temp_shift := (others => '0');

        case ALU_Sel is

            when "000" =>   -- Addition
                if Signed_Op = '1' then
                    temp_result_s := resize(A_s + B_s, 8);
                else
                    temp_result_u := resize(A_u + B_u, 8);
                    temp_result_s := signed(temp_result_u);
                end if;

            when "001" =>   -- Subtraction
                if Signed_Op = '1' then
                    temp_result_s := resize(A_s - B_s, 8);
                else
                    temp_result_u := resize(A_u - B_u, 8);
                    temp_result_s := signed(temp_result_u);
                end if;

            when "010" =>   -- Multiplication
                if Signed_Op = '1' then
                    temp_result_s := resize(A_s * B_s, 8);
                else
                    temp_result_u := resize(A_u * B_u, 8);
                    temp_result_s := signed(temp_result_u);
                end if;

            when "011" =>   -- Division
                if B /= "0000" then
                    if Signed_Op = '1' then
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_s / B_s));
                    else
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_u / B_u));
                    end if;
                end if;

            when "100" =>   -- Left Shift
                for i in 0 to 3 loop
                    if (i + shift_amt) <= 3 then
                        temp_shift(i + shift_amt) := A(i);
                    end if;
                end loop;
                temp_result_s(3 downto 0) := signed(temp_shift);

            when "101" =>   -- Right Shift
                for i in 0 to 3 loop
                    if (i - shift_amt) >= 0 then
                        temp_shift(i - shift_amt) := A(i);
                    end if;
                end loop;
                temp_result_s(3 downto 0) := signed(temp_shift);

            when "110" =>   -- Modulus
                if B /= "0000" then
                    if Signed_Op = '1' then
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_s rem B_s));
                    else
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_u mod B_u));
                    end if;
                end if;

            when "111" =>   -- Remainder
                if B /= "0000" then
                    if Signed_Op = '1' then
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_s rem B_s));
                    else
                        temp_result_s(3 downto 0) := signed(std_logic_vector(A_u mod B_u));
                    end if;
                end if;

            when others =>
                temp_result_s := (others => '0');

        end case;

        Result <= std_logic_vector(temp_result_s);

    end process;

    LD0 <= Result(0);
    LD1 <= Result(1);
    LD2 <= Result(2);
    LD3 <= Result(3);
    LD4 <= Result(4);
    LD5 <= Result(5);
    LD6 <= Result(6);
    LD7 <= Result(7);

end Behavioral;
