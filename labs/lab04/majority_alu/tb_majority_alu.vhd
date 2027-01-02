LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_majority_alu IS
END ENTITY tb_majority_alu;

ARCHITECTURE testbench OF tb_majority_alu IS
  
  COMPONENT majority_alu IS
    PORT (A, B       : IN std_logic_vector(7 DOWNTO 0);
          C, D       : IN std_logic_vector(7 DOWNTO 0);
          E, F       : IN std_logic_vector(7 DOWNTO 0);
          ctrl       : IN  std_logic_vector(2 DOWNTO 0);
          data_valid : OUT std_logic;
          decision   : OUT std_logic_vector(7 DOWNTO 0));
  END COMPONENT majority_alu;

  SIGNAL A_s, B_s, C_s, D_s, E_s, F_s, decision_s : std_logic_vector (7 DOWNTO 0);
  SIGNAL ctrl_s                                   : std_logic_vector (2 DOWNTO 0);
  SIGNAL data_valid_s                             : std_logic;

BEGIN
  
  UUT : majority_alu PORT MAP (A=>A_s, B=>B_s, C=>C_s, D=>D_s, E=>E_s, F=>F_s, ctrl=>ctrl_s, data_valid=>data_valid_s, decision=>decision_s);

  PROCESS
  BEGIN
    ctrl_s <= "100"; 
    A_s <= "00000001"; 
    B_s <= "00000001"; 
    C_s <= "00000001";
    D_s <= "00000001";
    E_s <= "00000001";
    F_s <= "00000000";
    WAIT FOR 10 NS;
    ASSERT decision_s = "00000010" AND data_valid_s = '1'
      REPORT "Case 1 failed" SEVERITY error;

    A_s <= "00000001"; 
    B_s <= "00000001"; 
    C_s <= "00000001";
    D_s <= "00000000";
    E_s <= "00000001";
    F_s <= "00000001";
    WAIT FOR 10 NS;
    ASSERT decision_s = "00000010" AND data_valid_s ='1'
      REPORT "Case 2 failed" SEVERITY error;
    
    A_s <= "00000001"; 
    B_s <= "00000000"; 
    C_s <= "00000001";
    D_s <= "00000001";
    E_s <= "00000001";
    F_s <= "00000001";
    WAIT FOR 10 NS;
    ASSERT decision_s = "00000010" AND data_valid_s ='1' 
      REPORT "Case 3 failed" SEVERITY error;

    A_s <= "00000001"; 
    B_s <= "00000010"; 
    C_s <= "00000100";
    D_s <= "00001000";
    E_s <= "00010000";
    F_s <= "01000000";
    WAIT FOR 10 NS;
    ASSERT decision_s = "ZZZZZZZZ" AND data_valid_s ='0'
      REPORT "Case 4 failed" SEVERITY error;

    REPORT "All tests done" SEVERITY note;
    WAIT;
  END PROCESS;
END ARCHITECTURE testbench;