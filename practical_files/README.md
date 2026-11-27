# Practical files

Spreadsheets and other files that students download from the BB512 book. The book links to them directly
(`https://github.com/jonesor/BB512_Book/raw/main/practical_files/<file>`), which works without a GitHub account.
Keep file names stable: renaming a file breaks its link in the book.

| File | Used in | Notes |
|---|---|---|
| `LV_competition_worksheet.xlsx` | Lotka-Volterra competition, Part 1 | Parameters, time column (t = 0 to 200), isocline ends and graphs ready; students type the formulas in B12 and C12 |
| `LV_competition_completed.xlsx` | Solutions: Lotka-Volterra competition | Completed sheet with the starting values; settles at (720, 640) |
| `LV_predator_prey_worksheet.xlsx` | Lotka-Volterra predator-prey dynamics, Parts 1, 3 and 4 | Built by `lecture_figures/lv_predation/build_worksheet.py`. Part 1: students type B12 and C12; Part 3 (prey K): students type the prey formula in B12; Part 4 (prey refuge): ready to use. 3000 rows (dt = 0.1 covers 300 time units) |
| `LV_predator_prey_completed.xlsx` | Solutions: Lotka-Volterra predator-prey dynamics | Completed sheet; dt = 1 gives (1050, 19.6) at t = 1 and prey extinction at t = 220 |
| `Geometric_Growth.xlsx` | Geometric growth | Template: lambda (B8), N0 (B10) and t = 0 to 20; steps 1 to 7 in rows 2 to 7 match the book; students fill N, logN and the geometric series check |
| `Geometric_Growth_Complete.xlsx` | Solutions: Geometric growth | Completed, with charts, SLOPE and lambda; row 31 shows N at t = 900 |
| `Estimating_Growth.xlsx` | Estimating lambda | Data only (1985 to 2009) |
| `Estimating_Growth_Completed.xlsx` | Solutions: Estimating lambda | ln(N), charts; slope from =SLOPE() (0.0696), lambda = 1.072 |
| `Stochastic_Population_Growth.xlsx` | Stochastic growth | Template: mean r 0.05, variance 0.1, N0 = 100 |
| `Stochastic_Population_Growth_Complete.xlsx` | Solutions: Stochastic growth | Completed, with chart |
| `Basic_Logistic_Growth.xlsx` | Basic logistic growth | Ready-built model to explore (N0 = 10, r_m = 0.8, K = 200) |
| `Deeper_Into_Logistic_Growth.xlsx` | Deeper into logistic growth | Ready-built; sheets Exponential, BasicLogistic, TimeLag (lag not yet added) |
| `Life_Tables_Exercises.xlsx` | Life tables | Template plus a worked-example sheet |
| `Life_Tables_Exercise_Complete.xlsx` | Solutions: Life tables | Completed, including the add-1-to-m(x) experiment |
| `How_Many_Eggs_Answers.xlsx` | Solutions: How many eggs | Optimum clutch of 4 (no start file: data are in the book) |
| `Trade_Offs_And_Force_Of_Selection.xlsx` | Trade-offs and force of selection | Ready-built: survival 0.8, m(x) = 10, R0 = 49.81. Survival in a row is survival *into* that age (used by both N and l(x)) |
| `Rice_On_A_Chessboard.xlsx` | Ambalappuzha (rice on a chessboard) | Template: square 1 filled in |
| `Rice_On_A_Chessboard_Completed.xlsx` | Solutions: rice on a chessboard | Completed |

The heritability CSVs live in `data/` (`heritability_pop1.csv`, `heritability_pop2.csv`) because the book build also reads them.
