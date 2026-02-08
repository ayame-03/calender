# Calender 
When executed with the year and month as arguments, it displays a calendar for that month starting on Sunday or Monday. As this was my first attempt at creating something while studying assembly language, the functions that make up the program are primarily written in assembly language.

This program was created in November 2023. Now, after some time has passed, I am documenting it on GitHub formatly.

## 1. Configuration

### 1.1 Application Entry Point
* **`main.c`**
* **Description**: The program's entry point.
* **Functionality**: Accepts year and month as command-line arguments, converts them to integers using `atoi`, and calls the primary assembly function `mk1cal`.


### 1.2 Calendar Core Logic

* **`mk1cal.s`**
* **Description**: Calculates the display content for a specific month.
* **Process**: Calls `mlen` to get the number of days and iterates through a loop (Sunday to Saturday) to populate the display array.
* **Registers**: `r0` (Year), `r1` (Month), `r2` (Target Array), `r7` (Days in month), `r8` (Horizontal offset), `r9` (Row count), `r10` (Loop counter).


* **`moffset.s`**
* **Description**: Calculates the day-of-the-week offset using Zeller's Congruence.
* **Formula**: 
* **Process**: Uses `divsub` for quotient calculations and `modsub` to find the final remainder (0 for Sunday, 6 for Saturday).
* **Registers**: `r0` (Year), `r1` (Month), `r2` (Day) → Returns result in `r0`.


* **`mlen.s`**
* **Description**: Determines the number of days in a given month.
* **Process**: Calls `feblen` for February. Returns 30 for April, June, September, and November, and 31 for all other months.
* **Registers**: `r1` (Month) → Returns result in `r0`.


* **`feblen.s`**
* **Description**: Determines if a year is a leap year.
* **Condition**: A year is a leap year if it is divisible by 4 AND (not divisible by 100 OR divisible by 400).
* **Process**: Calls `modsub` to check divisibility.
* **Registers**: `r1` (Year) → Returns `1` for Leap Year, `0` for Common Year in `r0`.


### 1.3 Arithmetic Subroutines (Low-Level)

* **`divsub.s`**
* **Description**: Performs division via repeated subtraction.
* **Process**: Subtracts the divisor (`r1`) from the dividend (`r4`) until the dividend is smaller than the divisor. The count of subtractions is returned as the quotient.
* **Registers**: `r4` (Dividend → Quotient), `r1` (Divisor).


* **`modsub.s`**
* **Description**: Calculates the remainder (modulo) via repeated subtraction.
* **Process**: Subtracts the divisor (`r1`) from the dividend (`r0`) until . The remaining value in `r0` is the remainder.
* **Registers**: `r0` (Dividend → Remainder), `r1` (Divisor).



| File | Process |
| ---- | ------- |
| moffset.s | Calcurate the day of the week \*|

### *(1) moffset.s
 It calcurates the day of the week for a given date, month, and year based on following Zeller’s congruence.
```math
\bigg\{y + \Big(\frac{y}{4}\Big) - \Big(\frac{y}{100}\Big) + \Big(\frac{y}{400}\Big) + \Big(\frac{13\times m+8}{5}\Big) + d \bigg\} \%7
```
- y: year, m: month, d: day

### (2) mlen.s
This program calculates the number of days for a given month (r1).

For February, it calls the feblen function to determine if it is a leap year, returning 29 or 28 days accordingly. It returns 30 days for April, June, September, and November, and 31 days for all other months.

| Month | Number of days  |
| ---- | ------ |
| 2                     | 28 or 29 |
| 4, 6, 9, 11           | 30       |
| 1, 3, 5, 7, 8, 10, 12 | 31       |

### (3) mk1cal.s
This program calculates the calendar display for a given month. 

It takes the year and month as arguments (r0, r1) and a destination array (r2). The program calls the mlen function to store the number of days in r7, while using registers r8 through r10 to manage the horizontal offset, row count, and loop iterations. It populates the array by processing dates from Sunday to Saturday, looping until the end of the month.

### (4) feblen.s
This program determines whether a given year (r1) is a leap year.

It calls the modsub function to check if the year is divisible by 4, not divisible by 100, or divisible by 400. If the conditions for a leap year are met, it sets a flag and returns 1 in r0.
### (5) divsub.s
### (6) modsub.s
### (7) main.c

## 2. Run program
```
$ cc  moffset.s divsub.s modsub.s mlen.s feblen.s mk1cal.s main.c
$ ./a.out 2025 10
          1  2  3  4
 5  6  7  8  9 10 11
12 13 14 15 16 17 18
19 20 21 22 23 24 25
26 27 28 29 30 31   
```

## 3. Functional extension
```
$ cal 10 2025
    October 2025
Su Mo Tu We Th Fr Sa
          1  2  3  4
 5  6  7  8  9 10 11
12 13 14 15 16 17 18
19 20 21 22 23 24 25
26 27 28 29 30 31   
```


### (8)
### (9)
### (10)


