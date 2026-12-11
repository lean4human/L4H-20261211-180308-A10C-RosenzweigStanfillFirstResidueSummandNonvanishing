import Mathlib

def wishpool_target_prop : Prop :=
  let bell (n k : ℕ) (s : ℕ → ℂ) : ℂ :=
    let profiles :=
      (Finset.univ : Finset (Fin (n - k + 1) → Fin (k + 1))).filter fun profile =>
        Finset.sum Finset.univ (fun i => (profile i).val) = k ∧
          Finset.sum Finset.univ (fun i => (i.val + 1) * (profile i).val) = n
    Finset.sum profiles fun profile =>
      ((Nat.factorial k : ℂ) /
        Finset.prod Finset.univ (fun i => (Nat.factorial (profile i).val : ℂ))) *
      Finset.prod Finset.univ (fun i => s (i.val + 1) ^ (profile i).val)
  let s2 (j : ℕ) : ℂ := -(bernoulli j : ℂ) / (j : ℂ)
  let p (n : ℕ) (t : ℂ) : ℂ :=
    Finset.sum (Finset.range (n + 1)) fun k =>
      (-1 : ℂ)^k / (Nat.factorial k : ℂ) * bell n k s2 * t^k
  let r (α : ℝ) (j : ℕ) : ℂ :=
    (-1 : ℂ)^j * ((2 : ℂ)^j - 2 * (Real.cos (2 * α) : ℂ)) / (Nat.factorial j : ℂ)
  let c (α : ℝ) (j : ℕ) : ℂ :=
    (1 / (2 * (Real.sin α : ℂ))) *
      Finset.sum (Finset.range (j + 1)) (fun k =>
        ((-1 : ℂ)^k * (Nat.factorial (2 * k) : ℂ) /
          ((16 : ℂ)^k * (Nat.factorial k : ℂ)^2 * (Real.sin α : ℂ)^(2 * k))) *
        bell j k (r α))
  let d (α : ℝ) (j k : ℕ) : ℂ :=
    if k = 0 then
      if j = 0 then 1 else 0
    else
      (1 / (Nat.factorial (2 * j) : ℂ)) *
        Finset.sum (Finset.Icc k j) (fun ell =>
          ((Nat.choose (ell - 1) (k - 1) : ℂ) * (-1 : ℂ)^(ell - k) /
            ((4 : ℂ)^ell * (Real.sin α : ℂ)^(2 * ell))) *
          Finset.sum (Finset.range (2 * ell + 1)) (fun v =>
            (-1 : ℂ)^v * (Nat.choose (2 * ell) v : ℂ) * ((ell : ℂ) - (v : ℂ))^(2 * j)))
  let b (α : ℝ) (i k : ℕ) : ℂ :=
    Finset.sum (Finset.range (i / 2 + 1)) fun j =>
      d α (k + j) k * c α (i - 2 * j)
  let weight (k : ℕ) : ℂ :=
    (Finset.prod (Finset.range k) (fun q => (1 / 2 : ℂ) + (q : ℂ)))^2 /
      (Nat.factorial k : ℂ)^2
  let firstSummand (m : ℕ) (α : ℝ) : ℂ :=
    Finset.sum (Finset.Icc 1 (m + 1)) fun ell =>
      (-1 : ℂ)^ell * (Nat.factorial ell : ℂ) * p (m + 1 - ell) (-(m : ℂ)) *
        Finset.sum (Finset.range (ell / 2 + 1)) (fun k =>
          weight k * b α (ell - 2 * k) k)
  ∀ (m : ℕ) (α : ℝ), 0 < α → α < Real.pi → firstSummand m α ≠ 0
