import Mathlib

def HardinA233177Target.normal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def HardinA233177Target.Legal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 4),
      (r.val ≤ s.val + 1 ∧ s.val ≤ r.val + 1) →
      A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
        (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧ HardinA233177Target.normal A

instance HardinA233177Target.instDecidableNormal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) :
    Decidable (HardinA233177Target.normal A) := inferInstanceAs (Decidable (∀ _, _ ∧ _))

private instance HardinA233177Target.instDecidableLegal {n : ℕ} (A : Fin 4 × Fin n → Fin 6) :
    Decidable (HardinA233177Target.Legal A) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def HardinA233177Target.a (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 4 × Fin n → Fin 6 => HardinA233177Target.Legal A)).card

/-- The width is n + 9, covering all widths greater than eight. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (HardinA233177Target.a (n+9) : ℤ) =
    64 * (HardinA233177Target.a (n+8) : ℤ) + 3328 * (HardinA233177Target.a (n+7) : ℤ) -
      77824 * (HardinA233177Target.a (n+6) : ℤ) - 1441792 * (HardinA233177Target.a (n+5) : ℤ) +
      28311552 * (HardinA233177Target.a (n+4) : ℤ) + 33554432 * (HardinA233177Target.a (n+3) : ℤ) -
      1073741824 * (HardinA233177Target.a (n+2) : ℤ)
