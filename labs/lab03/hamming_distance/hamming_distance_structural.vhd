LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ARCHITECTURE structural OF hamming_distance IS
  COMPONENT xor2 IS
    PORT (x, y : in std_logic;
          F : OUT std_logic);
  END COMPONENT xor2;

  COMPONENT addN IS
    GENERIC (N : integer := 4);
    PORT (a, b : IN  std_logic_vector(N-1 DOWNTO 0);
          sum  : OUT std_logic_vector(N DOWNTO 0));
  END COMPONENT addN;

  SIGNAL xor_s : std_logic_vector(7 DOWNTO 0);
  SIGNAL twobitsum_0, twobitsum_2, twobitsum_4, twobitsum_6 : std_logic_vector(1 DOWNTO 0);
  SIGNAL threebitsum_0, threebitsum_3 : std_logic_vector(2 DOWNTO 0); 
  SIGNAL dist : std_logic_vector(3 DOWNTO 0);
BEGIN
  XORs: FOR i IN 0 to 7 GENERATE
    X0: xor2 PORT MAP (x=>input1(i), y=>input2(i), F=>xor_s(i));
  END GENERATE XORs;

  sum2_0: addN GENERIC MAP (1)
               PORT MAP (a(0)=>xor_s(0), b(0)=>xor_s(1), sum=>twobitsum_0);
  sum2_2: addN GENERIC MAP (1)
               PORT MAP (a(0)=>xor_s(2), b(0)=>xor_s(3), sum=>twobitsum_2);
  sum2_4: addN GENERIC MAP (1)
               PORT MAP (a(0)=>xor_s(4), b(0)=>xor_s(5), sum=>twobitsum_4);
  sum2_6: addN GENERIC MAP (1)
               PORT MAP (a(0)=>xor_s(6), b(0)=>xor_s(7), sum=>twobitsum_6);
  
  sum3_0: addN GENERIC MAP (2)
               PORT MAP (twobitsum_0, twobitsum_2, threebitsum_0);
  sum3_2: addN GENERIC MAP (2)
               PORT MAP (twobitsum_4, twobitsum_6, threebitsum_3);

  sum4 : addN GENERIC MAP (3)
              PORT MAP (threebitsum_0, threebitsum_3, dist);
  output <= "0000" & dist;
END ARCHITECTURE structural;
