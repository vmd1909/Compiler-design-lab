\# Compiler Design Lab



FLEX and BISON programs implemented as part of the Compiler Design laboratory.



\## Exercises



| Exercise | Topic |

|---|---|

| 1 | Symbol Table |

| 2 | C Token Recognition |

| 3 | Arithmetic Expression Validation |

| 4 | Variable Name Validation |

| 5 | C Control Structure Validation |

| 6 | Arithmetic Expression Evaluation |

| 7 | Three-Address Code Generation |

| 8 | Type Checking |

| 9 | Code Optimization |

| 10 | TAC to 8086 Assembly Code Generation |



\## Tools Used



\- FLEX / WinFlexBison

\- BISON / WinFlexBison

\- GCC

\- C

\- PowerShell



\## Compilation



For FLEX-only programs:



```bash

win\_flex program.l

gcc lex.yy.c -o program.exe

