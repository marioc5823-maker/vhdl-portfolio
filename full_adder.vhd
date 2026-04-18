-- ============================================================
-- Lab 2 - Full Adder
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   A full adder adds two 1-bit inputs A, B and a Carry_In.
--   Outputs: Sum and Carry_Out
--   Uses two half adders internally.
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    Port (
        A         : in  STD_LOGIC;
        B         : in  STD_LOGIC;
        Carry_In  : in  STD_LOGIC;
        Sum       : out STD_LOGIC;
        Carry_Out : out STD_LOGIC
    );
end full_adder;

architecture Behavioral of full_adder is

    component half_adder
        Port (
            A     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            Sum   : out STD_LOGIC;
            Carry : out STD_LOGIC
        );
    end component;

    signal sum1, carry1, carry2 : STD_LOGIC;

begin

    HA1: half_adder
        port map (A => A, B => B, Sum => sum1, Carry => carry1);

    HA2: half_adder
        port map (A => sum1, B => Carry_In, Sum => Sum, Carry => carry2);

    Carry_Out <= carry1 OR carry2;

end Behavioral;
