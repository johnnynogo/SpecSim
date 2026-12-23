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
BEGIN
    PROCESS(A, B, Ci) IS
        VARIABLE A9, B9, S9 := unsigned(8 DOWNTO 0);
    BEGIN
        A9 <= '0' & unsigned(A);
        B9 <= '0' & unsigned(B);
        S9 <= A9 + B9 + unsigned(Ci);

        S <= std_logic_vector(S9(7 DOWNTO 0));
        Co <= std_logic_vector(S9(8));
    END PROCESS;
END ARCHITECTURE Behavior;