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
    SIGNAL f_o : STD_LOGIC;
BEGIN
    f_o <= a XOR b WHEN en = '1' else '0';
    f <= f_o;
END ARCHITECTURE rtl_concurrent;

-- Process
ARCHITECTURE rtl_process OF task1 IS
    SIGNAL f_o : STD_LOGIC;
BEGIN
    PROCESS(a, b, en) IS
    BEGIN
        IF en = '1' then
            f_o <= a XOR b;
        ELSE
            f_o <= '0';
        END IF;

        f <= f_o;
    END PROCESS;

    f <= f_o;
END ARCHITECTURE rtl_process;