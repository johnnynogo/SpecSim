LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_priority_encoder_4_to_2 IS
END ENTITY tb_priority_encoder_4_to_2;

ARCHITECTURE testbench OF tb_priority_encoder_4_to_2 IS
    COMPONENT priority_encoder_4x2 IS
        PORT (req3, req2, req1, req0 : IN  std_logic;
              code                   : OUT std_logic_vector(1 DOWNTO 0);
              active                 : OUT std_logic);
    END COMPONENT priority_encoder_4x2;

    SIGNAL req3_s, req2_s, req1_s, req0_s, active_s : std_logic;
    SIGNAL code_s                           : std_logic_vector(1 DOWNTO 0); 

    FOR ALL : priority_encoder_4x2 USE ENTITY work.priority_encoder_4x2(beh1);
BEGIN
    UUT: priority_encoder_4x2 PORT MAP(req3 => req3_s, req2 => req2_s, req1 => req1_s,
                                       req0 => req0_s, active => active_s, code => code_s);
    PROCESS
    BEGIN
        req3_s <= '0'; req2_s <= '0'; req1_s <= '0'; req0_s <= '0'; 
        WAIT FOR 10 NS;
        
        req3_s <= '0'; req2_s <= '0'; req1_s <= '0'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '0'; req1_s <= '1'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '0'; req1_s <= '1'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '1'; req1_s <= '0'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '1'; req1_s <= '0'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '1'; req1_s <= '1'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '0'; req2_s <= '1'; req1_s <= '1'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '0'; req1_s <= '0'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '0'; req1_s <= '0'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '0'; req1_s <= '1'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '0'; req1_s <= '1'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '1'; req1_s <= '0'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '1'; req1_s <= '0'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '1'; req1_s <= '1'; req0_s <= '0'; 
        WAIT FOR 10 NS;

        req3_s <= '1'; req2_s <= '1'; req1_s <= '1'; req0_s <= '1'; 
        WAIT FOR 10 NS;

        WAIT;
    END PROCESS;
END ARCHITECTURE;