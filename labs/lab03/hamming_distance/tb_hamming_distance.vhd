LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_hamming_distance IS
END ENTITY tb_hamming_distance;

ARCHITECTURE testbench OF tb_hamming_distance IS
  COMPONENT hamming_distance IS
  PORT (input1, input2 : IN std_logic_vector(7 DOWNTO 0);
        output         : OUT std_logic_vector(7 DOWNTO 0));
  END COMPONENT hamming_distance;

  SIGNAL input1_s, input2_s, output_s : std_logic_vector(7 DOWNTO 0);
BEGIN
  UUT : ENTITY WORK.hamming_distance(structural) PORT MAP (input1=>input1_s, input2=>input2_s, output=>output_s);
  
  PROCESS
  BEGIN
    input1_s <= "11001000"; input2_s <= "10101010";
    WAIT FOR 10 NS;

    input1_s <= "00010011"; input2_s <= "10010010";
    WAIT FOR 10 NS;

    input1_s <= "00000000"; input2_s <= "11111111";
    WAIT FOR 10 NS;

    input1_s <= "10101010"; input2_s <= "10101010";
    WAIT FOR 10 NS;

    WAIT;
  END PROCESS;
END ARCHITECTURE testbench;