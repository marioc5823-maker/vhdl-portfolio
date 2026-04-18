-- ============================================================
-- Lab 1 - SOP Boolean Function
-- Author  : Mario Cortinas (mac0881)
-- Course  : CSCE 3730
-- Description:
--   Implements the minimal SOP derived from minterms:
--   {0, 2, 3, 8, 9, 10, 11}
--
--   Simplified SOP: f = b'(a + c + d')
--
--   Truth Table (f=1 when):
--   Row 0  : a=0 b=0 c=0 d=0 -> f=1
--   Row 2  : a=0 b=0 c=1 d=0 -> f=1
--   Row 3  : a=0 b=0 c=1 d=1 -> f=1
--   Row 8  : a=1 b=0 c=0 d=0 -> f=1
--   Row 9  : a=1 b=0 c=0 d=1 -> f=1
--   Row 10 : a=1 b=0 c=1 d=0 -> f=1
--   Row 11 : a=1 b=0 c=1 d=1 -> f=1
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sop_function is
    Port (
        a : in  STD_LOGIC;
        b : in  STD_LOGIC;
        c : in  STD_LOGIC;
        d : in  STD_LOGIC;
        f : out STD_LOGIC
    );
end sop_function;

architecture Behavioral of sop_function is
begin
    -- Minimal SOP: f = b'(a + c + d')
    f <= (NOT b) AND (a OR c OR (NOT d));
end Behavioral;
