LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY gray_incrementer IS
  GENERIC (N : integer := 4);
  PORT (d_in   : IN     std_logic_vector(N-1 DOWNTO 0);
        binary : BUFFER std_logic_vector(N-1 DOWNTO 0);
        d_out  : OUT    std_logic_vector(N-1 DOWNTO 0));
END ENTITY gray_incrementer;

ARCHITECTURE dataflow OF gray_incrementer IS
  SIGNAL binary_incremented : std_logic_vector(N-1 DOWNTO 0);
BEGIN
  binary <= d_in XOR ('0' & binary(N-1 DOWNTO 1));
  binary_incremented <= std_logic_vector(unsigned(binary) + 1);
  d_out <= binary_incremented XOR ('0' & binary_incremented(N-1 DOWNTO 1));
END ARCHITECTURE dataflow;