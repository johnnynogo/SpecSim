LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY decoder_3to8 IS
    PORT (sel_in : IN  std_logic_vector(2 DOWNTO 0);
          en_in  : IN  std_logic;
          output : OUT std_logic_vector(7 DOWNTO 0));
END ENTITY decoder_3to8;

ARCHITECTURE df_conditional OF decoder_3to8 IS
BEGIN
    output <= "00000001" WHEN (sel_in="000" AND en_in='1') ELSE
              "00000010" WHEN (sel_in="001" AND en_in='1') ELSE
              "00000100" WHEN (sel_in="010" AND en_in='1') ELSE
              "00001000" WHEN (sel_in="011" AND en_in='1') ELSE
              "00010000" WHEN (sel_in="100" AND en_in='1') ELSE
              "00100000" WHEN (sel_in="101" AND en_in='1') ELSE
              "01000000" WHEN (sel_in="110" AND en_in='1') ELSE
              "10000000" WHEN (sel_in="111" AND en_in='1') ELSE
              "00000000";
END ARCHITECTURE df_conditional;

ARCHITECTURE df_select OF decoder_3to8 IS
    SIGNAL en_sel : std_logic_vector(3 DOWNTO 0);
BEGIN
    en_sel <= en_in & sel_in;

    WITH en_sel SELECT
        output <= "00000001" WHEN "1000",
                  "00000010" WHEN "1001",
                  "00000100" WHEN "1010",
                  "00001000" WHEN "1011",
                  "00010000" WHEN "1100",
                  "00100000" WHEN "1101",
                  "01000000" WHEN "1110",
                  "10000000" WHEN "1111",
                  "00000000" WHEN OTHERS;
END ARCHITECTURE df_select;

ARCHITECTURE beh_if_then OF decoder_3to8 IS
BEGIN
    PROCESS(sel_in, en_in)
    BEGIN
        IF (en_in = '0') THEN
            output <= "00000000";
        ELSIF (sel_in = "000") THEN
            output <= "00000001";
        ELSIF (sel_in = "001") THEN
            output <= "00000010";
        ELSIF (sel_in = "010") THEN
            output <= "00000100";
        ELSIF (sel_in = "011") THEN
            output <= "00001000";
        ELSIF (sel_in = "100") THEN
            output <= "00010000";
        ELSIF (sel_in = "101") THEN
            output <= "00100000";
        ELSIF (sel_in = "110") THEN
            output <= "01000000";
        ELSIF (sel_in = "111") THEN
            output <= "10000000";
        ELSE
            output <= "00000000";
        END IF;
    END PROCESS;
END ARCHITECTURE beh_if_then;

ARCHITECTURE beh_case_when OF decoder_3to8 IS
    SIGNAL en_sel : std_logic_vector(3 DOWNTO 0);
BEGIN
    en_sel <= en_in & sel_in;

    PROCESS(en_sel)
    BEGIN
        CASE en_sel IS
            WHEN "1000" => output <= "00000001";
            WHEN "1001" => output <= "00000010";
            WHEN "1010" => output <= "00000100";
            WHEN "1011" => output <= "00001000";
            WHEN "1100" => output <= "00010000";
            WHEN "1101" => output <= "00100000";
            WHEN "1110" => output <= "01000000";
            WHEN "1111" => output <= "10000000";
            WHEN OTHERS => output <= "00000000";
        END CASE;
    END PROCESS;
END ARCHITECTURE beh_case_when;