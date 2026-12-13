-- COPIED (2026-12-13) from purescript-baskerville, examples/sudoku/src/Sudoku/Solve.purs
-- at tag v0.1.3, the ref these tests were pinned to. The bridge's tests need a
-- fixed subject, and a published library keeps no path or git ref on a package
-- that does not publish, so the subject lives here. Changed in the copy: the
-- module's name and its imports of its siblings, and two imports of one module merged.

-- | The solver facade: givens in, saturated knowledge base out.
module Test.Bridge.Sudoku.Solve
  ( solve
  , solveWith
  , solveGrid
  , valueAt
  , solvedCount
  , isSolved
  ) where

import Prelude

import Data.Array as Array
import Data.Maybe (Maybe, isJust)
import Baskerville.Engine (Engine, learn)
import Baskerville.Kernel (emptyKB)
import Test.Bridge.Sudoku.Board (Cell, Digit, Placement, allCells, parseGrid)
import Test.Bridge.Sudoku.Rules (Given(..), SudokuClaim(..), SudokuRule, SudokuKB, engine, placedAt, view)

-- | Assert the givens as axioms and run the rules to fixpoint.
solve :: Array Placement -> SudokuKB
solve = solveWith engine

solveWith :: Engine Unit SudokuClaim SudokuRule Given -> Array Placement -> SudokuKB
solveWith eng givens =
  learn eng (emptyKB unit)
    { source: Given
    , claims: map (\g -> Is g.cell g.digit) givens
    }

solveGrid :: String -> SudokuKB
solveGrid = solve <<< parseGrid

valueAt :: SudokuKB -> Cell -> Maybe Digit
valueAt kb = placedAt (view kb)

solvedCount :: SudokuKB -> Int
solvedCount kb = Array.length (Array.filter (isJust <<< valueAt kb) allCells)

isSolved :: SudokuKB -> Boolean
isSolved kb = solvedCount kb == 81
