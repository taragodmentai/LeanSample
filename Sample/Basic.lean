import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Finset.Basic
import Mathlib.Order.Partition.Finpartition
import Mathlib.Order.Bounds.Basic

-- [1, n]までの整数の集合
def NaturalSet (n : ℕ) : Finset ℕ := Finset.Icc 1 n

-- k個の分割
def k_separate (k : ℕ) (NP : Finset ℕ) : Type :=
  { P : Finpartition NP // P.parts.card ≤ k }

-- schur Numberの条件
def schur_req (S : Finset ℕ) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a + b ≠ c

-- schur Numberの全条件
def schurNumber_req (n k : ℕ) : Prop :=
  ∃ P : k_separate k (NaturalSet n), ∀ S ∈ P.val.parts, schur_req S

-- schur Numberの定義
def schurNumber (k n : ℕ) : Prop :=
  IsGreatest {x : ℕ | 0 < x ∧ schurNumber_req x k} n
