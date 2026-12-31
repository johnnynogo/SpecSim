LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;


ENTITY tb_gray_incrementer IS
END ENTITY tb_gray_incrementer;


ARCHITECTURE dataflow OF tb_gray_incrementer IS

  COMPONENT gray_incrementer IS
    GENERIC (N : integer := 4);
    PORT (d_in   : IN     std_logic_vector(N-1 DOWNTO 0);
          binary : BUFFER std_logic_vector(N-1 DOWNTO 0);
          d_out  : OUT    std_logic_vector(N-1 DOWNTO 0));
  END COMPONENT gray_incrementer;

  SIGNAL d_in_s, binary_s, d_out_s : std_logic_vector(3 DOWNTO 0);

BEGIN

  UUT : gray_incrementer GENERIC MAP (4)
                         PORT MAP (d_in=>d_in_s, binary=>binary_s, d_out=>d_out_s);

  PROCESS
  BEGIN
    incrementer: FOR i IN 0 TO 15 LOOP
      d_in_s <= std_logic_vector(to_unsigned(i, 4));
      WAIT FOR 10 NS;
    END LOOP incrementer;
    WAIT;
  END PROCESS;

END ARCHITECTURE dataflow;