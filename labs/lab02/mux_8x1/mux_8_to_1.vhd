LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mux_8_to_1 IS
    PORT (inputs           : IN std_logic_vector(7 DOWNTO 0);
          selection_inputs : IN std_logic_vector(2 DOWNTO 0);
          output           : OUT std_logic);
END ENTITY mux_8_to_1;


ARCHITECTURE dataflow_when_else OF mux_8_to_1 IS
BEGIN
    output <= inputs(0) WHEN (selection_inputs="000") ELSE
              inputs(1) WHEN (selection_inputs="001") ELSE
              inputs(2) WHEN (selection_inputs="010") ELSE
              inputs(3) WHEN (selection_inputs="011") ELSE
              inputs(4) WHEN (selection_inputs="100") ELSE
              inputs(5) WHEN (selection_inputs="101") ELSE
              inputs(6) WHEN (selection_inputs="110") ELSE
              inputs(7);
END ARCHITECTURE dataflow_when_else;


ARCHITECTURE dataflow_select_when OF mux_8_to_1 IS
BEGIN
    WITH selection_inputs SELECT
        output <= inputs(0) WHEN "000",
                  inputs(1) WHEN "001",
                  inputs(2) WHEN "010",
                  inputs(3) WHEN "011",
                  inputs(4) WHEN "100",
                  inputs(5) WHEN "101",
                  inputs(6) WHEN "110",
                  inputs(7) WHEN OTHERS;
END ARCHITECTURE dataflow_select_when;


ARCHITECTURE behavior_if_then OF mux_8_to_1 IS
BEGIN
    PROCESS(inputs, selection_inputs)
    BEGIN
        IF (selection_inputs = "000") THEN
            output <= inputs(0);
        ELSIF (selection_inputs = "001") THEN
            output <= inputs(1);
        ELSIF (selection_inputs = "010") THEN
            output <= inputs(2);
        ELSIF (selection_inputs = "011") THEN
            output <= inputs(3);
        ELSIF (selection_inputs = "100") THEN
            output <= inputs(4);
        ELSIF (selection_inputs = "101") THEN
            output <= inputs(5);
        ELSIF (selection_inputs = "110") THEN
            output <= inputs(6);
        ELSE
            output <= inputs(7);
        END IF;
    END PROCESS;
END ARCHITECTURE behavior_if_then;


ARCHITECTURE behavior_case_when OF mux_8_to_1 IS
BEGIN
    PROCESS(inputs, selection_inputs)
    BEGIN
        CASE selection_inputs IS
            WHEN "000"  => output <= inputs(0);
            WHEN "001"  => output <= inputs(1);
            WHEN "010"  => output <= inputs(2);
            WHEN "011"  => output <= inputs(3);
            WHEN "100"  => output <= inputs(4);
            WHEN "101"  => output <= inputs(5);
            WHEN "110"  => output <= inputs(6);
            WHEN OTHERS => output <= inputs(7);
        END CASE;
    END PROCESS;
END ARCHITECTURE behavior_case_when;


ARCHITECTURE structural OF mux_8_to_1 IS
    COMPONENT mux_4_to_1 IS
        PORT (inputs_4_to_1           : IN  std_logic_vector(3 DOWNTO 0);
              selection_inputs_4_to_1 : IN  std_logic_vector(1 DOWNTO 0);
              output_4_to_1           : OUT std_logic);
    END COMPONENT;

    COMPONENT mux_2_to_1 IS
        PORT (inputs_2_to_1           : IN  std_logic_vector(1 DOWNTO 0);
              selection_inputs_2_to_1 : IN  std_logic;
              output_2_to_1           : OUT std_logic);
    END COMPONENT;

    SIGNAL n : std_logic_vector(1 DOWNTO 0);
BEGIN
    mux4_1: mux_4_to_1 PORT MAP (inputs_4_to_1           => inputs(3 DOWNTO 0), 
                                 selection_inputs_4_to_1 => selection_inputs(1 DOWNTO 0),
                                 output_4_to_1           => n(0));

    mux4_2: mux_4_to_1 PORT MAP (inputs_4_to_1           => inputs(7 DOWNTO 4),
                                 selection_inputs_4_to_1 => selection_inputs(1 DOWNTO 0),
                                 output_4_to_1 => n(1));

    mux2_1: mux_2_to_1 PORT MAP (inputs_2_to_1           => n(1 DOWNTO 0), 
                                 selection_inputs_2_to_1 => selection_inputs(2), 
                                 output_2_to_1           => output); 

END ARCHITECTURE structural;