LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tb_alu IS
END ENTITY tb_alu;


ARCHITECTURE testbench OF tb_alu IS
  
  COMPONENT alu IS
    GENERIC (N : integer := 3);
    PORT (src0, src1 : IN  std_logic_vector(N-1 DOWNTO 0);
          ctrl       : IN  std_logic_vector(2 DOWNTO 0);
          result     : OUT std_logic_vector(N-1 DOWNTO 0));
  END COMPONENT alu;

  SIGNAL src0_s, src1_s, result_s : std_logic_vector(3 DOWNTO 0);
  SIGNAL ctrl_s : std_logic_vector(2 DOWNTO 0);

BEGIN

  UUT : alu GENERIC MAP (N=>4)
            PORT MAP(src0=>src0_s, src1=>src1_s, ctrl=>ctrl_s, result=>result_s);

  PROCESS
  BEGIN
    src0_s <= "1010"; src1_s <= "0101";
    loop_a: FOR index IN 0 TO 7 LOOP
      ctrl_s <= std_logic_vector(to_unsigned(index, 3));
      WAIT FOR 10 NS;
    END LOOP;

    src0_s <= "0111"; src1_s <= "0001";
    loop_b: FOR index IN 0 TO 7 LOOP
      ctrl_s <= std_logic_vector(to_unsigned(index, 3));
      WAIT FOR 10 NS;
    END LOOP;

    WAIT;
  END PROCESS;
END ARCHITECTURE testbench;