+++
title = "Sudoku Solver with PyScript"
date = "2022-05-20"
description = "Type in the clues or scan a printed Sudoku. Python solves the puzzle in your browser, and the photo stays on your device."
tags = ["python", "pyscript", "javascript", "github-pages"]
weight = 30
hideComments = true
+++

Take a photo of a printed Sudoku or try the demo photo. The scanner
straightens the grid and highlights any digits it’s unsure about in amber.
Check those cells, then hit **Solve it!**

- type the clues or paste a whole grid if you already have the numbers
- spot conflicting clues in a row, column or 3×3 box
- find out whether the puzzle has one solution, several or none

PyScript runs the Python solver in the browser. It starts with the empty
cell that has the fewest possible digits and backtracks when it hits a
dead end. JavaScript handles the scan locally, so the photo never leaves
your device.

[Open the solver](https://suryanjena.github.io/Sudoku-Solver-with-PyScript/) · [Source on GitHub](https://github.com/SuryaNJena/Sudoku-Solver-with-PyScript)
