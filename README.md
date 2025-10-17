# Calender 
When executed with the year and month as arguments, it displays a calendar for that month starting on Sunday or Monday. As this was my first attempt at creating something while studying assembly language, the functions that make up the program are primarily written in assembly language.

This program was created in November 2023. Now, after some time has passed, I am documenting it on GitHub formatly.

## 1. Configuration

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
This is a program to calculate the number of days in a given month. 

The argument, representing a specific month, is stored in r1, and the program determines the last day of the month only for February, which is affected by leap years. In this case, it calls the leap year determination function feblen: if the return value is 1, it returns 29; otherwise, it returns 28. Furthermore, for months ending on the 30th, it returns 30. The remaining months are stored in r0 and return 31.

| Month | Number of days  |
| ---- | ------ |
| 2                     | 28 or 29 |
| 4, 6, 9, 11           | 30       |
| 1, 3, 5, 7, 8, 10, 12 | 31       |

## :hammer: 以下、工事中

### (3) mk1cal.s
### (4) feblen.s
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


