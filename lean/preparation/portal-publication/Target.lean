import Mathlib

def HardinA233179.Normal {n : ℕ} (A : Fin 6 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def HardinA233179.Legal {n : ℕ} (A : Fin 6 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 6),
      (r.val ≤ s.val + 1 ∧ s.val ≤ r.val + 1) →
      A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
        (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧ HardinA233179.Normal A

private instance hardinA233179DecidableNormal {n : ℕ} (A : Fin 6 × Fin n → Fin 6) :
    Decidable (HardinA233179.Normal A) := inferInstanceAs (Decidable (∀ _, _ ∧ _))

private instance hardinA233179DecidableLegal {n : ℕ} (A : Fin 6 × Fin n → Fin 6) :
    Decidable (HardinA233179.Legal A) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def HardinA233179.count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 6 × Fin n → Fin 6 => HardinA233179.Legal A)).card

/-- The empirical recurrence in OEIS A233179. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (HardinA233179.count (n+26) : ℤ) =
      448 * (HardinA233179.count (n+25) : ℤ) + 421888 * (HardinA233179.count (n+24) : ℤ) - 95682560 * (HardinA233179.count (n+23) : ℤ) - 48586817536 * (HardinA233179.count
        (n+22) : ℤ) + 7696581394432 * (HardinA233179.count (n+21) : ℤ) + 2219020623282176 * (HardinA233179.count (n+20) : ℤ) -
        331924968239529984 * (HardinA233179.count (n+19) : ℤ) - 45544058606667694080 * (HardinA233179.count (n+18) : ℤ) +
        7676565708838105251840 * (HardinA233179.count (n+17) : ℤ) + 384720682715267981115392 * (HardinA233179.count (n+16) : ℤ) -
        90389119748153097756606464 * (HardinA233179.count (n+15) : ℤ) - 732939612340266155036901376 * (HardinA233179.count (n+14) : ℤ) +
        559176850836005482125888323584 * (HardinA233179.count (n+13) : ℤ) - 7028965514623047698676841447424 * (HardinA233179.count (n+12)
        : ℤ) - 1887473560557987165955670813966336 * (HardinA233179.count (n+11) : ℤ) +
        44169859058027396737075939400220672 * (HardinA233179.count (n+10) : ℤ) + 3500683050361467360162023730212503552 *
        (HardinA233179.count (n+9) : ℤ) - 101555160700421718306247628235154128896 * (HardinA233179.count (n+8) : ℤ) -
        3466958920006006825501354764976208740352 * (HardinA233179.count (n+7) : ℤ) +
        108207134224866861549607317549181730553856 * (HardinA233179.count (n+6) : ℤ) +
        1701156622829501613469275506203267231121408 * (HardinA233179.count (n+5) : ℤ) -
        52659376845749069097884147249280994259238912 * (HardinA233179.count (n+4) : ℤ) -
        315694924216699133847365011797178367569035264 * (HardinA233179.count (n+3) : ℤ) +
        9366312983382861719445001674512311832511774720 * (HardinA233179.count (n+2) : ℤ)
