LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY priority_encoder_4x2 IS
    PORT(req3, req2, req1, req0 : IN  std_logic;
         code                   : OUT std_logic_vector(1 DOWNTO 0);
         active                 : OUT std_logic);
END ENTITY priority_encoder_4x2;

ARCHITECTURE df1 OF priority_encoder_4x2 IS
    SIGNAL active_code : std_logic_vector(2 DOWNTO 0);
BEGIN
    active_code <= "111" WHEN (req3 = '1') ELSE
                   "110" WHEN (req2 = '1') ELSE
                   "101" WHEN (req1 = '1') ELSE
                   "100" WHEN (req0 = '1') ELSE
                   "000";
    
    active <= active_code(2);
    code   <= active_code(1 DOWNTO 0);
END ARCHITECTURE df1;

ARCHITECTURE df2 OF priority_encoder_4x2 IS
    SIGNAL req         : std_logic_vector(3 DOWNTO 0);
    SIGNAL active_code : std_logic_vector(2 DOWNTO 0);
BEGIN
    req <= req3 & req2 & req1 & req0;
    WITH req SELECT
        active_code <= "111" WHEN "1000" | "1001" | "1010" | "1011" | "1100" | "1101" | "1110" | "1111",
                       "110" WHEN "0100" | "0101" | "0110" | "0111",
                       "101" WHEN "0010" | "0011",
                       "100" WHEN "0001",
                       "000" WHEN OTHERS;
    
    active <= active_code(2);
    code   <= active_code(1 DOWNTO 0);
END ARCHITECTURE df2;

ARCHITECTURE beh1 OF priority_encoder_4x2 IS
BEGIN
    PROCESS(req3, req2, req1, req0)
    BEGIN
        IF (req3 = '1') THEN
            code <= "11"; active <= '1';
        ELSIF (req2 = '1') THEN
            code <= "10"; active <= '1';
        ELSIF (req1 = '1') THEN
            code <= "01"; active <= '1';
        ELSIF (req0 = '1') THEN
            code <= "00"; active <= '1';
        ELSE
            code <= "00"; active <= '0';
        END IF;
    END PROCESS;
END ARCHITECTURE beh1;

ARCHITECTURE beh2 OF priority_encoder_4x2 IS
    SIGNAL req : std_logic_vector(3 DOWNTO 0);
    SIGNAL active_code : std_logic_vector(2 DOWNTO 0);
BEGIN
    req <= req3 & req2 & req1 & req0;

    PROCESS(req)
    BEGIN
        CASE req IS
            WHEN "1000" | "1001" | "1010" | "1011" | "1100" | "1101" | "1110"| "1111" => active_code <= "111";
            WHEN "0100" | "0101" | "0110" | "0111" => active_code <= "110";
            WHEN "0010" | "0011" => active_code <= "101";
            WHEN "0001" => active_code <= "100";
            WHEN OTHERS => active_code <= "000";
        END CASE;
    END PROCESS;

    active <= active_code(2);
    code <= active_code(1 DOWNTO 0);
END ARCHITECTURE beh2;