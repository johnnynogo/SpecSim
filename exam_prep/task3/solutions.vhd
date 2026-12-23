PROCESS(A, B, Ci) IS
    VARIABLE A9, B9, S9 : unsigned(8 DOWNTO 0);
BEGIN
    A9 := '0' & unsigned(A);
    B9 := '0' & unsigned(B);
    S9 := A9 + B9 + ('0' & Ci);
    S  <= std_logic_vector(S9(7 DOWNTO 0));
    Co <= S9(8);
END PROCESS;