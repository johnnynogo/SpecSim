LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY hamming_distance IS
  PORT (input1, input2 : IN std_logic_vector(7 DOWNTO 0);
        output         : OUT std_logic_vector(7 DOWNTO 0));
END ENTITY hamming_distance;

ARCHITECTURE behavior OF hamming_distance IS
  SIGNAL D              : std_logic_vector(7 DOWNTO 0);
  SIGNAL s0, s1, s2, s3 : unsigned(1 DOWNTO 0);
  SIGNAL s4, s5         : unsigned(2 DOWNTO 0);
  SIGNAL total          : unsigned(3 DOWNTO 0);
BEGIN
  D <= input1 XOR input2;

  s0 <= ('0' & D(0)) + ('0' & D(1));
  s1 <= ('0' & D(2)) + ('0' & D(3));
  s2 <= ('0' & D(4)) + ('0' & D(5));
  s3 <= ('0' & D(6)) + ('0' & D(7));

  s4 <= ('0' & s0) + ('0' & s1);
  s5 <= ('0' & s2) + ('0' & s3);

  total <= ('0' & s4) + ('0' & s5);

  output <= std_logic_vector(resize(total, 8));

END ARCHITECTURE behavior;
