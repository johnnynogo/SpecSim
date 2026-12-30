LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY barrel_shifter IS
  PORT (d_in  : IN std_logic_vector(7 DOWNTO 0);
        lar   : IN std_logic_vector(1 DOWNTO 0);
        amt   : IN std_logic_vector(2 DOWNTO 0);
        d_out : OUT std_logic_vector(7 DOWNTO 0));
END ENTITY barrel_shifter;

ARCHITECTURE behavior OF barrel_shifter IS
BEGIN
  PROCESS (d_in, lar, amt)
    VARIABLE r, l, a : std_logic_vector(7 DOWNTO 0);
  BEGIN
  
    r := d_in;
    l := d_in;
    a := d_in;

    IF (amt(0) = '1') THEN 
      r := r(0) & r(7 DOWNTO 1);      
      l := '0' & l(7 DOWNTO 1);
      a := a(7) & a(7) & a(6 DOWNTO 1);
    END IF;

    IF (amt(1) = '1') THEN 
      r := r(1 DOWNTO 0) & r(7 DOWNTO 2); 
      l := "00" & l(7 DOWNTO 2);
      a := a(7) & a(7) & a(7) & a(6 DOWNTO 2);
    END IF;

    IF (amt(2) = '1') THEN 
      r := r(3 DOWNTO 0) & r(7 DOWNTO 4); 
      l := "0000" & l(7 DOWNTO 4);
      a := a(7) & a(7) & a(7) & a(7) & a(7) & a(6 DOWNTO 4);
    END IF;

    CASE lar IS
      WHEN "00" => d_out <= l;
      WHEN "01" => d_out <= a;
      WHEN "10" => d_out <= r;
      WHEN OTHERS => d_out <= d_in;
    END CASE;

  END PROCESS;
END ARCHITECTURE behavior;