LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_mux_8_to_1 IS
END ENTITY;

ARCHITECTURE testbench OF tb_mux_8_to_1 IS
    COMPONENT mux_8_to_1 IS
    PORT (inputs           : IN std_logic_vector(7 DOWNTO 0);
          selection_inputs : IN std_logic_vector(2 DOWNTO 0);
          output           : OUT std_logic);
    END COMPONENT;

    SIGNAL inputs_s           : std_logic_vector(7 DOWNTO 0);
    SIGNAL selection_inputs_s : std_logic_vector(2 DOWNTO 0);
    SIGNAL output_s           : std_logic;

    FOR ALL : mux_8_to_1 USE ENTITY work.mux_8_to_1(dataflow_when_else);
BEGIN
    comp_to_test: mux_8_to_1 PORT MAP (inputs           => inputs_S, 
                                       selection_inputs => selection_inputs_s,
                                       output           => output_s);
    PROCESS
    BEGIN
        inputs_s <= "10110010"; selection_inputs_s <= "000";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "001";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "010";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "011";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "100";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "101";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "110";
        WAIT FOR 10 NS;

        inputs_s <= "10110010"; selection_inputs_s <= "111";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "000";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "001";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "010";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "011";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "100";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "101";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "110";
        WAIT FOR 10 NS;

        inputs_s <= "01001101"; selection_inputs_s <= "111";
        WAIT FOR 10 NS;

        WAIT;
    END PROCESS;
END ARCHITECTURE testbench;
