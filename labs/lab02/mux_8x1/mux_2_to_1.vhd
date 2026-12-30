LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY mux_2_to_1 IS
    PORT (inputs_2_to_1         : IN  std_logic_vector(1 DOWNTO 0);
        selection_inputs_2_to_1 : IN  std_logic;
        output_2_to_1           : OUT std_logic);
END ENTITY;


ARCHITECTURE behavior_2_to_1_mux OF mux_2_to_1 IS
BEGIN
    PROCESS(inputs_2_to_1, selection_inputs_2_to_1)
    BEGIN
        CASE selection_inputs_2_to_1 IS
            WHEN '0'    => output_2_to_1 <= inputs_2_to_1(0);
            WHEN OTHERS => output_2_to_1 <= inputs_2_to_1(1);
        END CASE;
    END PROCESS;
END ARCHITECTURE behavior_2_to_1_mux;


ARCHITECTURE structural OF mux_2_to_1 IS
    COMPONENT inv IS
        PORT (x : IN std_logic; F : OUT std_logic);
    END COMPONENT;
    COMPONENT and2 IS
        PORT (x, y : IN std_logic; F : OUT std_logic);
    END COMPONENT;
    COMPONENT or2 IS
        PORT (x, y : IN std_logic; F : OUT std_logic);
    END COMPONENT;

    SIGNAL s_n, a0, a1 : std_logic;
BEGIN
    u_inv : inv  PORT MAP (x => selection_inputs_2_to_1, F => s_n);
    u_and0: and2 PORT MAP (x => inputs_2_to_1(0), y => s_n,                     F => a0);
    u_and1: and2 PORT MAP (x => inputs_2_to_1(1), y => selection_inputs_2_to_1, F => a1);
    u_or  : or2  PORT MAP (x => a0, y => a1, F => output_2_to_1);
END ARCHITECTURE structural;