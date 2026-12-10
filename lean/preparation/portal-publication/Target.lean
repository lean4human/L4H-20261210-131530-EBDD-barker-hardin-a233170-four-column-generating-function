import Mathlib

private abbrev Row := Fin 4 → Fin 6

private def rowLegal (c : Row) : Prop :=
  ∀ j : Fin 3, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 5

private def bonds (c d : Row) : Prop :=
  ∀ j : Fin 3,
    (c j.castSucc ≠ d j.succ ∧ (c j.castSucc).val + (d j.succ).val ≠ 5) ∧
    (c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 5)

private instance (c : Row) : Decidable (rowLegal c) := inferInstanceAs (Decidable (∀ _, _ ∧ _))
private instance (c d : Row) : Decidable (bonds c d) := inferInstanceAs (Decidable (∀ _, (_ ∧ _) ∧ (_ ∧ _)))

private def hardinA233170Normal {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, 4*q.1.val + q.2.val < 4*p.1.val + p.2.val ∧ A q = 1) ∧
    (A p = 3 → ∃ q, 4*q.1.val + q.2.val < 4*p.1.val + p.2.val ∧ A q = 2)

private def Legal {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ i, rowLegal (fun j => A (i,j))) ∧
  (∀ (i : Fin n) (h : i.val+1<n), bonds (fun j => A (i,j))
    (fun j => A (⟨i.val+1,h⟩,j))) ∧ hardinA233170Normal A
private instance {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Decidable (hardinA233170Normal A) :=
  inferInstanceAs (Decidable (∀ _, (_ → _) ∧ (_ → _)))
private instance {n : ℕ} (A : Fin n × Fin 4 → Fin 6) : Decidable (Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))
private def a (n : ℕ) : ℕ := (Finset.univ.filter (fun A : Fin n × Fin 4 → Fin 6 => Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
    (PowerSeries.mk fun n => (a n : ℚ)) =
      2*X*(5-240*X+2048*X^2)*((1-16*X)*(1-112*X+1024*X^2))⁻¹
