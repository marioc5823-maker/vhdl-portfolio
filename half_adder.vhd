-- ============================================================
-- Lab 2 - Half Adder
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   A half adder adds two 1-bit inputs A and B.
--   Outputs: Sum and Carry
--   Sum   = A XOR B
--   Carry = A AND B
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder is
    Port (
        A     : in  STD_LOGIC;
        B     : in  STD_LOGIC;
        Sum   : out STD_LOGIC;
        Carry : out STD_LOGIC
    );
end half_adder;

architecture Behavioral of half_adder is
begin
    Sum   <= A XOR B;
    Carry <= A AND B;
end Behavioral;
