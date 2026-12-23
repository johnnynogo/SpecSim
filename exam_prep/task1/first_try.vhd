LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY task1 IS
    PORT (
        a, b, en : IN  STD_LOGIC;
        f        : OUT STD_LOGIC
    );
END ENTITY;

-- Concurrent signal assignment
ARCHITECTURE rtl_concurrent OF task1 IS
    SIGNAL a_s, b_s, f_o, en_s : STD_LOGIC;
BEGIN
    a  <= a_s;
    b  <= b_s;
    en <= en_s;

    WHEN en <= '1' then f_o <= a XOR b else f_o <= '0';

    f <= f_o;
END ARCHITECTURE rtl;

-- Process
ARCHITECTURE rtl_process OF task1 IS
BEGIN
    PROCESS(a, b, en) IS
    BEGIN
        IF en_s = '1' then
            f_o <= a_s XOR b_s;
        ELSE
            f_o <= '0';
        END IF;
    END PROCESS;

    f <= f_o;
END ARCHITECTURE rtl;