LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY AddN IS
    GENERIC (N : integer := 8);
    PORT (A, B : IN  std_logic_vector(N-1 DOWNTO 0);
          Ci   : IN  std_logic;
          S    : OUT std_logic_vector(N-1 DOWNTO 0);
          Co   : OUT std_logic);
END ENTITY AddN;

ARCHITECTURE Struct OF AddN IS
    COMPONENT fulladder IS
        PORT (a, b, ci : IN  std_logic;
              s, co    : OUT std_logic);
    END COMPONENT;
    SIGNAL c : std_logic_vector(0 TO N);      -- c(i) = carry into stage i
BEGIN
    c(0) <= Ci;                               -- start: carry-in from the port

    G: FOR i IN 0 TO N-1 GENERATE
        FA: fulladder PORT MAP (a => A(i), b => B(i), ci => c(i),
                                s => S(i), co => c(i+1));
    END GENERATE G;

    Co <= c(N);                               -- end: carry-out to the port
END ARCHITECTURE Struct;