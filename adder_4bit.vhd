-- ============================================================
-- Lab 2 - 4-Bit Ripple Carry Adder
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   A 4-bit adder built from four full adders chained together.
--   Inputs  : A[3:0], B[3:0] from switches SW0-SW7
--   Outputs : Sum[3:0] on LD0-LD3, Carry_Out on LD4
--   Mapped to Nexys 4 DDR board:
--     SW[3:0]  = A, SW[7:4] = B
--     LD[3:0]  = Sum, LD[4] = Carry_Out
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_4bit is
    Port (
        SW  : in  STD_LOGIC_VECTOR(7 downto 0);   -- SW[3:0]=A, SW[7:4]=B
        LD  : out STD_LOGIC_VECTOR(4 downto 0)    -- LD[3:0]=Sum, LD[4]=Carry
    );
end adder_4bit;

architecture Behavioral of adder_4bit is

    component full_adder
        Port (
            A         : in  STD_LOGIC;
            B         : in  STD_LOGIC;
            Carry_In  : in  STD_LOGIC;
            Sum       : out STD_LOGIC;
            Carry_Out : out STD_LOGIC
        );
    end component;

    signal A, B   : STD_LOGIC_VECTOR(3 downto 0);
    signal carries : STD_LOGIC_VECTOR(4 downto 0);

begin

    A <= SW(3 downto 0);
    B <= SW(7 downto 4);

    carries(0) <= '0';  -- initial carry-in is 0

    FA0: full_adder port map (A => A(0), B => B(0), Carry_In => carries(0), Sum => LD(0), Carry_Out => carries(1));
    FA1: full_adder port map (A => A(1), B => B(1), Carry_In => carries(1), Sum => LD(1), Carry_Out => carries(2));
    FA2: full_adder port map (A => A(2), B => B(2), Carry_In => carries(2), Sum => LD(2), Carry_Out => carries(3));
    FA3: full_adder port map (A => A(3), B => B(3), Carry_In => carries(3), Sum => LD(3), Carry_Out => carries(4));

    LD(4) <= carries(4);  -- final carry out

end Behavioral;
