LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY AddN IS
    GENERIC (int N := 8);
    PORT (A, B : IN std_logic_vector(N-1 DOWNTO 0);
          Ci : IN std_logic;
          S : OUT std_logic_vector(N-1 DOWNTO 0);
          Co : OUT std_logic);
END ENTITY AddN;

ARCHITECTURE Behavior OF AddN IS
BEGIN
    COMPONENT fulladder IS
        PORT (a, b, ci : IN;
              s, co : OUT);
    END COMPONENT fulladder;

    F: FOR i 0 TO 8 GENERATE
        IF i=0 GENERATE
            G: fulladder PORT MAP(A=>a(0), B=>b(0), Ci='0', S=>s(0), Co=>co);
        ELSE IF i=8 GENERATE 

        ELSE 
            G: fulladder PORT MAP(A=>a(i), B=>b(i), Ci(s(i)));
        END IF; 
    END GENERATE
END ARCHITECTURE Behavior;