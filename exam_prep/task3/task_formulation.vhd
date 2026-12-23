Code (on paper, no slides first). Write an 8-bit adder with carry-in and carry-out using numeric_std. Ports: A, B : IN std_logic_vector(7 DOWNTO 0), Ci : IN std_logic, S : OUT std_logic_vector(7 DOWNTO 0), Co : OUT std_logic. Use a process with a variable.

The idea is right: extend to 9 bits, add, split off the carry. Six errors, as hints:
Where can variables be declared? See question 2.
The process is missing something between its header and its first statement.
Which operator do variables use for assignment?
Does numeric_std define + for std_logic_vector? Which type should the variables be, and how do you convert A?
'0' & Ci is how many bits? Does that fit in a variable declared as 9 bits?
If S9 has the type you chose in point 4, can you assign S9(7 DOWNTO 0) directly to the std_logic_vector port S?