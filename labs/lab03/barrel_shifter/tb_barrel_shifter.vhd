LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_barrel_shifter IS
END ENTITY tb_barrel_shifter;

ARCHITECTURE testbench OF tb_barrel_shifter IS
  COMPONENT barrel_shifter IS
    PORT (d_in  : IN std_logic_vector(7 DOWNTO 0);
          lar   : IN std_logic_vector(1 DOWNTO 0);
          amt   : IN std_logic_vector(2 DOWNTO 0);
          d_out : OUT std_logic_vector(7 DOWNTO 0));
  END COMPONENT barrel_shifter;

  SIGNAL d_in_s, d_out_s : std_logic_vector(7 DOWNTO 0);
  SIGNAL lar_s           : std_logic_vector(1 DOWNTO 0);
  SIGNAL amt_s           : std_logic_vector(2 DOWNTO 0);
BEGIN
  UUT : ENTITY WORK.barrel_shifter(behavior) PORT MAP (d_in=>d_in_s, lar=>lar_s, amt=>amt_s, d_out=>d_out_s);
  PROCESS
  BEGIN
    
    d_in_s <= "10110011"; lar_s <= "00"; amt_s <= "001";
    WAIT FOR 10 NS;

    lar_s <= "01";
    WAIT FOR 10 NS;

    lar_s <= "10";
    WAIT FOR 10 NS;

    lar_s <= "11";
    WAIT FOR 10 NS;

    amt_s <= "010";
    WAIT FOR 10 NS;

    d_in_s <= "00110011"; lar_s <= "00";
    WAIT FOR 10 NS;

    lar_s <= "01";
    WAIT FOR 10 NS;

    lar_s <= "10";
    WAIT FOR 10 NS;

    lar_s <= "11";
    WAIT FOR 10 NS;

    amt_s <= "111";
    WAIT FOR 10 NS;

    lar_s <= "00";
    WAIT FOR 10 NS;

    lar_s <= "01";
    WAIT FOR 10 NS;

    lar_s <= "10";
    WAIT FOR 10 NS;

    lar_s <= "11";
    WAIT FOR 10 NS;

    amt_s <= "000"; lar_s <="10";
    WAIT FOR 10 NS;

    d_in_s <= "10110011"; lar_s <= "01"; amt_s <= "111";
    WAIT FOR 10 NS;

    WAIT;
  END PROCESS;
END ARCHITECTURE testbench;