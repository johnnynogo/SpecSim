LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY addN IS
  GENERIC (N : integer := 4);
  PORT (a, b : IN  std_logic_vector(N-1 DOWNTO 0);
        sum  : OUT std_logic_vector(N DOWNTO 0));
END ENTITY addN;

ARCHITECTURE behavior OF addN IS
  SIGNAL sum_s : unsigned(N DOWNTO 0);
BEGIN
  PROCESS(a, b)
  BEGIN
    sum_s <= unsigned('0' & a) + unsigned('0' & b);
  END PROCESS;

  sum <= std_logic_vector(sum_s);

END ARCHITECTURE behavior;