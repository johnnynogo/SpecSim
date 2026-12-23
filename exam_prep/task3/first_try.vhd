LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY adder8bit IS
    PORT (A, B : IN std_logic_vector(7 DOWNTO 0);
          Ci : IN std_logic;
          S : OUT std_logic_vector(7 DOWNTO 0);
          Co : OUT std_logic);
END ENTITY adder8bit;

ARCHITECTURE Behavior OF adder8bit IS
    VARIABLE A9, B9, Ci9, S9 : std_logic_vector(8 DOWNTO 0);
BEGIN
    PROCESS(A, B, Ci) IS
        A9 <= '0' & A;
        B9 <= '0' & B;
        Ci9 <= '0' & Ci;
        S9 <= A9 + B9 + Ci9;

        S <= S9(7 DOWNTO 0);
        Co <= S9(8);
    END PROCESS;
END ARCHITECTURE Behavior;