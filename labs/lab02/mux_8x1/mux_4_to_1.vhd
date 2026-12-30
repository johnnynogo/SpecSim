LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY mux_4_to_1 IS
    PORT (inputs_4_to_1           : IN  std_logic_vector(3 DOWNTO 0);
          selection_inputs_4_to_1 : IN  std_logic_vector(1 DOWNTO 0);
          output_4_to_1           : OUT std_logic);
END ENTITY;


ARCHITECTURE behavior_4_to_1_mux OF mux_4_to_1 IS
BEGIN
    PROCESS(inputs_4_to_1, selection_inputs_4_to_1)
    BEGIN
        CASE selection_inputs_4_to_1 IS
            WHEN "00"   => output_4_to_1 <= inputs_4_to_1(0);
            WHEN "01"   => output_4_to_1 <= inputs_4_to_1(1);
            WHEN "10"   => output_4_to_1 <= inputs_4_to_1(2);
            WHEN OTHERS => output_4_to_1 <= inputs_4_to_1(3);
        END CASE;
    END PROCESS;
END ARCHITECTURE behavior_4_to_1_mux;