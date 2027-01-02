LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY majority_alu IS
  PORT (A, B       : IN std_logic_vector(7 DOWNTO 0);
        C, D       : IN std_logic_vector(7 DOWNTO 0);
        E, F       : IN std_logic_vector(7 DOWNTO 0);
        ctrl       : IN  std_logic_vector(2 DOWNTO 0);
        data_valid : OUT std_logic;
        decision   : OUT std_logic_vector(7 DOWNTO 0));
END ENTITY majority_alu;


ARCHITECTURE structural OF majority_alu IS

  COMPONENT alu IS
    GENERIC (N : integer := 3);
    PORT (src0, src1 : IN  std_logic_vector(N-1 DOWNTO 0);
          ctrl       : IN  std_logic_vector(2 DOWNTO 0);
          result     : OUT std_logic_vector(N-1 DOWNTO 0));
  END COMPONENT alu;

  SIGNAL r0, r1, r2 : std_logic_vector(7 DOWNTO 0);

BEGIN
  
  ALU0 : alu GENERIC MAP (N => 8) PORT MAP(src0=>A, src1=>B, ctrl=>ctrl, result=>r0);
  ALU1 : alu GENERIC MAP (N => 8) PORT MAP(src0=>C, src1=>D, ctrl=>ctrl, result=>r1);
  ALU2 : alu GENERIC MAP (N => 8) PORT MAP(src0=>E, src1=>F, ctrl=>ctrl, result=>r2);

  data_valid <= '1' WHEN (r0 = r1) ELSE
                '1' WHEN (r0 = r2) ELSE
                '1' WHEN (r1 = r2) ELSE 
                '0';

  decision   <= r0 WHEN (r0 = r1) ELSE
                r0 WHEN (r0 = r2) ELSE
                r1 WHEN (r1 = r2) ELSE
                (OTHERS => 'Z');

END ARCHITECTURE structural;