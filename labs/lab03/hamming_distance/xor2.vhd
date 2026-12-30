LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY xor2 IS
  PORT (x, y : IN  std_logic;
        F    : OUT std_logic);
END ENTITY xor2;

ARCHITECTURE dataflow OF xor2 IS
BEGIN
  F <= x XOR y;
END ARCHITECTURE dataflow;
