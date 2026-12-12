## Compilable rate, android.jar + -sourcepath, 355 first-party classes

| stratum | compilable | sample | rate |
|---|---|---|---|
| activity | 24 | 60 | 40.0 % |
| adapter | 41 | 60 | 68.3 % |
| bean | 50 | 60 | 83.3 % |
| fragment | 2 | 5 | 40.0 % |
| interface | 60 | 60 | 100.0 % |
| other | 48 | 60 | 80.0 % |
| service | 3 | 5 | 60.0 % |
| util | 24 | 45 | 53.3 % |
| **all** | **252** | **355** | **70.99 %** |

A class counts as compilable when no diagnostic is attributed to its own file. The closure around it may still fail; 2341 files in the closure carried diagnostics, 21435 in total.
