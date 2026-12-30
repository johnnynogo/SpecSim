LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_decoder_3_to_8 IS
END ENTITY tb_decoder_3_to_8;

ARCHITECTURE testbench OF tb_decoder_3_to_8 IS
    COMPONENT decoder_3to8 IS
    PORT (sel_in : IN std_logic_vector(2 DOWNTO 0);
          en_in  : IN  std_logic;
          output : OUT std_logic_vector(7 DOWNTO 0));
    END COMPONENT;

    SIGNAL sel_in_s   : std_logic_vector(2 DOWNTO 0);
    SIGNAL en_in_s    : std_logic;
    SIGNAL output_s   : std_logic_vector(7 DOWNTO 0);

    FOR ALL : decoder_3to8 USE ENTITY work.decoder_3to8(beh_case_when);
BEGIN
    comp_to_test: decoder_3to8 PORT MAP (sel_in => sel_in_s, en_in => en_in_s, output => output_s);

    PROCESS
    BEGIN
        en_in_s <= '0'; sel_in_s <= "000";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "000";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "001";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "001";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "010";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "010";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "011";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "011";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "100";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "100";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "101";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "101";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "110";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "110";
        WAIT FOR 10 NS;

        en_in_s <= '0'; sel_in_s <= "111";
        WAIT FOR 10 NS;

        en_in_s <= '1'; sel_in_s <= "111";
        WAIT FOR 10 NS;

        WAIT;
    END PROCESS;
END ARCHITECTURE testbench;