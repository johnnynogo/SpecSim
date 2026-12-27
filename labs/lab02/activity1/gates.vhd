LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY inv IS
    PORT (x : IN std_logic; F : OUT std_logic);
END ENTITY inv;
ARCHITECTURE beh OF inv IS
BEGIN
    F <= NOT x;
END ARCHITECTURE beh;

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY and2 IS
    PORT (x, y : IN std_logic; F : OUT std_logic);
END ENTITY and2;
ARCHITECTURE beh OF and2 IS
BEGIN
    F <= x AND y;
END ARCHITECTURE beh;

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
ENTITY or2 IS
    PORT (x, y : IN std_logic; F : OUT std_logic);
END ENTITY or2;
ARCHITECTURE beh OF or2 IS
BEGIN
    F <= x OR y;
END ARCHITECTURE beh;