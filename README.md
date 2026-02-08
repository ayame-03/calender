# Calender 
When executed with the year and month as arguments, it displays a calendar for that month starting on Sunday or Monday. As this was my first attempt at creating something while studying assembly language, the functions that make up the program are primarily written in assembly language.

This program was created in November 2023. Now, after some time has passed, I am documenting it on GitHub formatly.

## 1. Configuration

### Application Entry Point
#### (1) **`main.c`**
The program's entry point.
Accepts year and month as command-line arguments, converts them to integers using `atoi`, and calls the primary assembly function `mk1cal`.


### Calendar Core Logic

#### (2) **`mk1cal.s`**
Calculates the display content for a specific month.
Calls `mlen` to get the number of days and iterates through a loop (Sunday to Saturday) to populate the display array.
* **Registers**: `r0` (Year), `r1` (Month), `r2` (Target Array), `r7` (Days in month), `r8` (Horizontal offset), `r9` (Row count), `r10` (Loop counter).


#### (3) **`moffset.s`**
Calculates the day-of-the-week offset using Zeller's Congruence. Uses `divsub` for quotient calculations and `modsub` to find the final remainder (0 for Sunday, 6 for Saturday).

* **Formula**: (y: year, m: month, d: day)
```math
\bigg\{y + \Big(\frac{y}{4}\Big) - \Big(\frac{y}{100}\Big) + \Big(\frac{y}{400}\Big) + \Big(\frac{13\times m+8}{5}\Big) + d \bigg\} \%7
```
* **Registers**: `r0` (Year), `r1` (Month), `r2` (Day) → Returns result in `r0`.


#### (4) **`mlen.s`**
Determines the number of days in a given month.
Calls `feblen` for February. Returns 30 for April, June, September, and November, and 31 for all other months.
* **Registers**: `r1` (Month) → Returns result in `r0`.
  
| Month | Number of days  |
| ---- | ------ |
| 2                     | 28 or 29 |
| 4, 6, 9, 11           | 30       |
| 1, 3, 5, 7, 8, 10, 12 | 31       |

#### (5) **`feblen.s`**
Determines if a year is a leap year.
A year is a leap year if it is divisible by 4 AND (not divisible by 100 OR divisible by 400).
Calls `modsub` to check divisibility.
* **Registers**: `r1` (Year) → Returns `1` for Leap Year, `0` for Common Year in `r0`.


### Arithmetic Subroutines (Low-Level)

#### (6) **`divsub.s`**
Performs division via repeated subtraction.
Subtracts the divisor (`r1`) from the dividend (`r4`) until the dividend is smaller than the divisor. The count of subtractions is returned as the quotient.
* **Registers**: `r4` (Dividend → Quotient), `r1` (Divisor).


#### (7) **`modsub.s`**
Calculates the remainder (modulo) via repeated subtraction.
Subtracts the divisor (`r1`) from the dividend (`r0`) until . The remaining value in `r0` is the remainder.
* **Registers**: `r0` (Dividend → Remainder), `r1` (Divisor).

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
Added headers for month names and days of the week.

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


