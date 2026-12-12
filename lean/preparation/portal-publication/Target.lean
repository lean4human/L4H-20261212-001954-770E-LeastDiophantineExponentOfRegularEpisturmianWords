import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    let hasPrefix : List (Fin d) → List (Fin d) → Prop :=
      fun initial word => ∃ tail : List (Fin d), word = initial ++ tail
    let eligible : (ℕ → Fin d) → Prop :=
      fun t =>
        ∃ (a starts : ℕ → ℕ) (cycle directive : ℕ → Fin d)
          (central : ℕ → List (Fin d)),
          (∀ k : ℕ, 0 < a k) ∧
          starts 0 = 0 ∧
          (∀ k : ℕ, starts (k + 1) = starts k + a k) ∧
          (∀ k : ℕ, cycle (k + d) = cycle k) ∧
          (∀ i j : ℕ, i < d → j < d → cycle i = cycle j → i = j) ∧
          (∀ k j : ℕ, j < a k → directive (starts k + j) = cycle k) ∧
          (d = 2 ∨ ∀ N : ℕ, ∃ k : ℕ, N ≤ k ∧ 3 ≤ a k) ∧
          central 0 = [] ∧
          (∀ k : ℕ,
            let initial := central k ++ [directive k]
            let closedWord := central (k + 1)
            closedWord.reverse = closedWord ∧
              hasPrefix initial closedWord ∧
              ∀ p : List (Fin d), p.reverse = p → hasPrefix initial p →
                closedWord.length ≤ p.length) ∧
          (∀ v : List (Fin d),
            (∃ i : ℕ, List.ofFn (fun j : Fin v.length => t (i + j.val)) = v) ↔
              ∃ (k : ℕ) (beforeFactor afterFactor : List (Fin d)),
                central k = beforeFactor ++ v ++ afterFactor)
    let dio : (ℕ → Fin d) → EReal :=
      fun t =>
        sSup {ρ : EReal | ∃ r : ℝ, ρ = (r : EReal) ∧
          ∀ N : ℕ, ∃ u p n : ℕ,
            0 < p ∧ N ≤ n ∧ u + p ≤ n ∧
            (∀ j : ℕ, u + j + p < n → t (u + j) = t (u + j + p)) ∧
            r ≤ (n : ℝ) / ((u + p : ℕ) : ℝ)}
    ∃ m : EReal,
      (∃ t : ℕ → Fin d, eligible t ∧ dio t = m) ∧
      ∀ t : ℕ → Fin d, eligible t → m ≤ dio t
