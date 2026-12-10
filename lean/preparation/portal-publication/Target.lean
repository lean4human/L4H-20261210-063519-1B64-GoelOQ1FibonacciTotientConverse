import Mathlib

/-- The least positive period of the Fibonacci residues modulo n. -/
noncomputable def GoelOQ1.pisanoPeriod (n : ℕ) : ℕ :=
  sInf {t : ℕ | 0 < t ∧ ∀ m : ℕ, Nat.fib (m + t) % n = Nat.fib m % n}

/-- The least positive index of a Fibonacci number divisible by p. -/
noncomputable def GoelOQ1.zeroRank (p : ℕ) : ℕ :=
  sInf {k : ℕ | 0 < k ∧ p ∣ Nat.fib k}

/-- The canonical representatives of the residue classes in Goel's S(q). -/
def GoelOQ1.goodResidues (q : ℕ) : Set ℕ :=
  {r | r < GoelOQ1.pisanoPeriod q ∧
    ∀ m : ℕ, 0 < m → Nat.ModEq (GoelOQ1.pisanoPeriod q) m r →
      q ∣ Nat.totient (Nat.fib m)}

/-- Aradhya Goel, arXiv:2604.17847v3, Conjecture 4.4 and OQ1. -/
def wishpool_target_prop : Prop :=
  ∀ q : ℕ, q.Prime → Odd q → (GoelOQ1.goodResidues q).Nonempty →
    ∃ p : ℕ, p.Prime ∧ Nat.ModEq q p 1 ∧
      GoelOQ1.zeroRank p ∣ GoelOQ1.pisanoPeriod q
