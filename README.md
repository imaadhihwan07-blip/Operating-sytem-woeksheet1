# Operating Systems – Worksheet 1

**University:** UWE Bristol  
**Module:** UFCFWK-15-2 Operating Systems

## Task 1.2 – Adding Two Integers in Assembly

### Objective
This program asks the user to enter two integers, adds them together, and displays the result.

### Implementation
The program uses `read_int` to read the numbers, adds them, and displays the result using the output routines.

### Code snippet

```nasm
mov eax, [integer1]
add eax, [integer2]
mov [result], eax
```

### Testing

Input: `5` and `6`

Output:

```text
Enter a number: 5
Enter a number: 6
The sum of 5 and 6 is: 11
```

## Task 2.1 – Welcome Message and Input Validation

### Objective
This program asks for the user's name and how many welcome messages to print. It accepts counts greater than 50 and less than 100.

### Implementation
The program reads the name and count, checks that the count is between 51 and 99, and uses a loop to print the welcome message the requested number of times. Invalid counts display an error message.

### Code snippet

```nasm
cmp eax, 50
jle invalid_input
cmp eax, 100
jge invalid_input
```

### Testing
Tested with the name `Imaadh` and count `51`. The program printed the welcome message 51 times.

## Task 2.2 – Sum an Array of 100 Integers

### Objective
This program creates an array containing the integers from 1 to 100 and calculates their sum.

### Implementation
The program fills an array with values from 1 to 100, then loops through the array and adds each value to a running total.

### Code snippet

```nasm
mov ecx, 100
mov eax, 1
mov edi, numbers
```

### Testing

Expected and actual output:

```text
Sum of numbers 1 to 100: 5050
```

## Task 2.3 – Sum a User-Selected Range

### Objective
This program asks the user for a starting number and an ending number, then calculates the sum of the inclusive range.

### Implementation
The program validates that both numbers are between 1 and 100 and that the start is not greater than the end. It then loops through the range and adds each number.

### Code snippet

```nasm
mov eax, [start_num]
mov ebx, [end_num]
cmp eax, ebx
jg invalid_range
```

### Testing

Input: start `34`, end `60`

Expected and actual sum: `1269`

## Task 3 – Makefile

### Objective
The Makefile automates assembling and linking the programs.

### Implementation
The default `all` target builds `task1`, `task1_2`, `task2_1`, `task2_2`, and `task2_3`. The `clean` target removes generated object files and executables.

### Testing
The command `make clean && make` successfully assembled and linked all five programs. Linker warnings about `.note.GNU-stack` appeared, but the build completed.

## Project Structure

```text
Operating-sytem-woeksheet1/
├── Makefile
├── README.md
└── src/
    ├── asm_io.asm
    ├── asm_io.inc
    ├── driver.c
    ├── task1.asm
    ├── task1_2.asm
    ├── task2_1.asm
    ├── task2_2.asm
    └── task2_3.asm
```

## Conclusion

The assembly programs were assembled and linked successfully. The programs were tested with sample inputs, and the Makefile automates building the executables.
