-- Baroco: All P are M; some S are not M; therefore some S are not P.
theorem baroco {α : Type} (P M S : α → Prop)
    (h1 : ∀ x, P x → M x) (h2 : ∃ x, S x ∧ ¬ M x) : ∃ x, S x ∧ ¬ P x :=
  match h2 with
  | ⟨x, hs, hnm⟩ => ⟨x, hs, fun hp => hnm (h1 x hp)⟩
#print axioms baroco
-- Darapti needs a non-empty subject: All M are P, all M are S ⊢ some S are P.
theorem darapti {α : Type} (P M S : α → Prop) (ne : ∃ x, M x)
    (h1 : ∀ x, M x → P x) (h2 : ∀ x, M x → S x) : ∃ x, S x ∧ P x :=
  match ne with
  | ⟨x, hm⟩ => ⟨x, h2 x hm, h1 x hm⟩
#print axioms darapti
-- Without ne, Darapti fails on an empty M:
example : ¬ (∀ (P M S : Empty → Prop), (∀ x, M x → P x) → (∀ x, M x → S x) → ∃ x, S x ∧ P x) :=
  fun h => match h (fun _ => True) (fun _ => True) (fun _ => True) (fun x => x.elim) (fun x => x.elim) with
    | ⟨x, _⟩ => x.elim
