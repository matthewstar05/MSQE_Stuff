# examfinalkeys

RStudio addins that insert the universal ECON 5021 Final Exam data-analysis framework for each question (**Part A: Q1–Q15** from Unit 3 + **Part C: Q16–Q35** from Unit 4, where Final `Q = 15 + Unit4_Q`).

## Shortcuts (RStudio only: `com.rstudio.desktop`)

Hold **`Shift + Tab`**, then press the question key (tapping `Shift + Tab` alone still unindents normally):

| Keys (`Shift+Tab` + ...) | Questions | Coverage |
|---|---|---|
| `1 2 3 4 5 6 7 8 9 0` | Q1 – Q10 | Part A: OLS/BP/HC0 (1–4), FE/Cluster (5–7), FRED AR(1) (8–10) |
| `Q W E R T Y U I O P` | Q11 – Q20 | Part A mean + FRED merge/ACF/HAC (11–15), Part C ARCH(1) (16–20, U4 Q1–Q5) |
| `A S D F G H J K L ;` | Q21 – Q30 | Part C custom density (21–24, U4 Q6–9), Exp MLE (25–29, U4 Q10–14), Mix setup (30, U4 Q15) |
| `Z X C V B` | Q31 – Q35 | Part C normal mixture comp-1/MLE/LR test (31–35, U4 Q16–Q20) |

Chain: Karabiner-Elements rule (only when `^com\.rstudio\.desktop$` is frontmost) -> `Ctrl+Alt+[Shift+]Cmd+<letter>`
-> RStudio addin binding (`~/.config/rstudio/keybindings/addins.json`) -> `examfinalkeys::qN()`.

Install / reinstall after editing `R/snippets.R`:

```sh
R CMD INSTALL SS1-ECON5021-AdvEconometrics1/Scripts/examfinalkeys
```

Then restart RStudio so it reloads the package and `~/.config/rstudio/keybindings/addins.json`.
