import Mathlib

def LinCliqueFreeSixDraft.ends {n : ℕ} (e : Fin n × Fin n) : Finset (Fin n) :=
  {e.1, e.2}

structure LinCliqueFreeSixDraft.Coloring (n w : ℕ) where
  edges : Finset (Fin n × Fin n)
  color : (Fin n × Fin n) → ℕ
  ordered : ∀ e ∈ edges, e.1 < e.2
  palette : ∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ w
  proper : ∀ e ∈ edges, ∀ f ∈ edges, ∀ v ∈ LinCliqueFreeSixDraft.ends e,
    v ∈ LinCliqueFreeSixDraft.ends f → color e = color f → e = f
  covers : ∀ t : ℕ, 1 ≤ t → t ≤ w → ∃ e ∈ edges, color e = t
  first : Fin n → ℕ
  stop : Fin n → ℕ
  spectrum : ∀ v t,
    (∃ e ∈ edges, color e = t ∧ v ∈ LinCliqueFreeSixDraft.ends e) ↔
      first v ≤ t ∧ t < stop v

def LinCliqueFreeSixDraft.Coloring.cliqueFreeSeven {n w : ℕ}
    (G : LinCliqueFreeSixDraft.Coloring n w) : Prop :=
  ¬ ∃ s : Finset (Fin n), s.card = 7 ∧
    ∀ u ∈ s, ∀ v ∈ s, u ≠ v → (u, v) ∈ G.edges ∨ (v, u) ∈ G.edges

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → n % 3 ≠ 0 →
    IsGreatest {w : ℕ | 0 < w ∧ ∃ G : LinCliqueFreeSixDraft.Coloring n w, G.cliqueFreeSeven}
      (if n = 2 then 1 else if n = 4 then 4 else (5 * n - 9) / 3)
