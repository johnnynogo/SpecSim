LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY Add4 IS
    PORT (A, B : IN std_logic_vector(3 DOWNTO 0);
          Ci   : IN std_logic;
          Co   : OUT std_logic;
          S    : OUT std_logic_vector(3 DOWNTO 0));
END ENTITY Add4;

ARCHITECTURE structural OF Add4 IS
    COMPONENT fulladder IS
        PORT(a, b, cin : IN std_logic;
             co, s : OUT std_logic);
    END COMPONENT fulladder;

    SIGNAL c1, c2, c3 : std_logic; 
BEGIN
    fulladder0: fulladder PORT MAP (A(0), B(0), Ci, S(0), c1);
    fulladder1: fulladder PORT MAP (A(1), B(1), c1, S(1), c2);
    fulladder2: fulladder PORT MAP (A(2), B(2), c2, S(2), c3);
    fulladder3: fulladder PORT MAP (A(3), B(3), c3, S(3), co);
END ARCHITECTURE structural;