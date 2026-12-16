# Outils du TP « Méthode adjointe en temps discret ».
#
# Ce fichier est chargé par le notebook (`include`) : vous n'avez pas à le
# modifier. Le notebook donne le contrat de chaque fonction et un exemple
# d'utilisation ; le code est ici pour les curieux.

using DualNumbers
using LinearAlgebra
using Printf

# ---------------------------------------------------------------------------
# Mesure du temps de calcul
# ---------------------------------------------------------------------------

"""
    temps_min(f; repetitions = 3)

Temps d'exécution de `f()`, en secondes : le minimum sur `repetitions`
exécutions, après une première exécution non mesurée (compilation).

# Exemple

```julia
temps_min(() -> sum(rand(10^6)))   # environ 1e-4
```
"""
function temps_min(f; repetitions = 3)
    f()
    return minimum(@elapsed(f()) for _ ∈ 1:repetitions)
end

"""
    pente_loglog(xs, ys)

Pente de la droite des moindres carrés qui ajuste les points
`(log10(xs[i]), log10(ys[i]))` : si `ys ≈ C xs^q`, la pente vaut environ `q`.

# Exemple

```julia
pente_loglog([10, 100, 1000], [2e-3, 2e-1, 2e1])   # 2.0
```
"""
function pente_loglog(xs, ys)
    X = [ones(length(xs)) log10.(xs)]
    return (X \ log10.(ys))[2]
end

"""
    descente_gradient(J, ∇J, u0; pas = :fixe, α = 1.0, itmax = 50_000,
                      tol_abs = 1e-10, tol_rel = 1e-8, δ = 0.0, ω = 1e-4)

Descente de gradient u ← u - α ∇J(u), à partir de `u0` (qui n'est pas modifié).

Choix du pas (`pas`) :
- `:fixe` : le pas `α` à chaque itération ;
- `:armijo` : recherche linéaire d'Armijo par rebroussement. On part du double du pas
  accepté à l'itération précédente (de `α` à la première), et on le divise par 2 jusqu'à
  J(u - α g) ≤ J(u) - ω α ‖g‖², où g = ∇J(u).

Critères d'arrêt, testés dans cet ordre après chaque itération (u⁺ est le nouvel
itéré, u l'ancien) :
- `flag = 0`, convergence : ‖∇J(u⁺)‖ ≤ max(tol_rel ‖∇J(u0)‖, tol_abs) ;
- `flag = 1`, stagnation de u : ‖u⁺ - u‖ ≤ δ max(tol_rel ‖u‖, tol_abs) ;
- `flag = 2`, stagnation de J : |J(u⁺) - J(u)| ≤ δ max(tol_rel |J(u)|, tol_abs),
  testé seulement si la méthode utilise J (`pas = :armijo`) ou si `δ > 0` ;
- `flag = 3` : `itmax` itérations faites.

Avec la valeur par défaut `δ = 0`, les tests de stagnation ne détectent que l'arrêt
complet, dû aux erreurs d'arrondi (u⁺ = u, ou J(u⁺) = J(u) avec Armijo). Avec un pas
fixe et `δ = 0`, la méthode n'a pas besoin de J, qui n'est pas évalué : près de
l'optimum, J(u⁺) - J(u) est de l'ordre de α ‖∇J(u)‖² et atteint l'arrondi bien avant
que le gradient ne cesse de décroître.

Renvoie le `NamedTuple` `(u, normes, flag, iterations)` : le dernier itéré, le vecteur
des normes ‖∇J(u⁽ʲ⁾)‖ de `u0` au dernier itéré, le critère d'arrêt et le nombre
d'itérations.

# Exemple

```julia
F(u) = (u[1]^2 + 10u[2]^2) / 2
∇F(u) = [u[1], 10u[2]]
u, normes, flag, iterations = descente_gradient(F, ∇F, [1.0, 1.0]; α = 0.1)
r = descente_gradient(F, ∇F, [1.0, 1.0]; pas = :armijo)
r.u, r.flag
```
"""
function descente_gradient(J, ∇J, u0; pas = :fixe, α = 1.0, itmax = 50_000,
                           tol_abs = 1e-10, tol_rel = 1e-8, δ = 0.0, ω = 1e-4)
    pas ∈ (:fixe, :armijo) || throw(ArgumentError("pas doit valoir :fixe ou :armijo"))
    u = copy(u0)
    utilise_J = pas == :armijo || δ > 0
    Ju = utilise_J ? J(u) : NaN
    g = ∇J(u)
    normes = [norm(g)]
    flag = normes[1] ≤ tol_abs ? 0 : -1
    iterations = 0
    a = α
    while flag == -1
        iterations += 1
        if pas == :armijo
            a = 2a
            while J(u - a * g) > Ju - ω * a * normes[end]^2 && a > 1e-16
                a /= 2
            end
        end
        u⁺ = u - a * g
        J⁺ = utilise_J ? J(u⁺) : NaN
        g = ∇J(u⁺)
        push!(normes, norm(g))
        if normes[end] ≤ max(tol_rel * normes[1], tol_abs)
            flag = 0
        elseif norm(u⁺ - u) ≤ δ * max(tol_rel * norm(u), tol_abs)
            flag = 1
        elseif utilise_J && abs(J⁺ - Ju) ≤ δ * max(tol_rel * abs(Ju), tol_abs)
            flag = 2
        elseif iterations ≥ itmax
            flag = 3
        end
        u, Ju = u⁺, J⁺
    end
    return (u = u, normes = normes, flag = flag, iterations = iterations)
end

"""
    vecteur_canonique(N, k)

Le `k`-ième vecteur de la base canonique de ℝᴺ.

# Exemple

```julia
vecteur_canonique(3, 2)   # [0.0, 1.0, 0.0]
```
"""
vecteur_canonique(N, k) = [j == k ? 1.0 : 0.0 for j ∈ 1:N]

# ---------------------------------------------------------------------------
# Gradient par le calcul direct
# ---------------------------------------------------------------------------

"""
    gradient_direct(P, u)

Gradient de Ĵ = `cout(P, ⋅)` en `u` par le **calcul direct** : pour chaque
k = 1, …, N, une passe avant propage, en même temps que l'état, sa dérivée par
rapport à `u[k]` ; on obtient ainsi la k-ième composante du gradient, exacte à
l'arrondi près. Il faut donc N passes avant.

Utilise `cout` (et donc `passe_avant`), écrites dans le notebook. Techniquement,
la dérivée est propagée par des nombres duaux (paquet DualNumbers) : c'est le mode
direct de la différentiation automatique.

# Exemple

```julia
gradient_direct(probleme_metro(10.0), zeros(5))
```
"""
function gradient_direct(P, u)
    N = length(u)
    return [dualpart(cout(P, Dual.(u, vecteur_canonique(N, k)))) for k ∈ 1:N]
end

# ---------------------------------------------------------------------------
# Méthode de Newton
# ---------------------------------------------------------------------------

"""
    newton(∇J, ∇²J, u0; itmax = 100, tol_abs = 1e-10, tol_rel = 1e-8)

Méthode de Newton u ← u - ∇²J(u)⁻¹ ∇J(u), à partir de `u0` (qui n'est pas modifié),
avec le critère d'arrêt de convergence de `descente_gradient` :
‖∇J(u)‖ ≤ max(tol_rel ‖∇J(u0)‖, tol_abs) (`flag = 0`), ou `itmax` itérations
(`flag = 3`).

Renvoie le `NamedTuple` `(u, normes, flag, iterations)`, comme `descente_gradient`.

# Exemple

```julia
r = newton(u -> [u[1], 10u[2]], u -> [1.0 0.0; 0.0 10.0], [1.0, 1.0])
r.u, r.iterations
```
"""
function newton(∇J, ∇²J, u0; itmax = 100, tol_abs = 1e-10, tol_rel = 1e-8)
    u = copy(u0)
    g = ∇J(u)
    normes = [norm(g)]
    iterations = 0
    while normes[end] > max(tol_rel * normes[1], tol_abs) && iterations < itmax
        iterations += 1
        u = u - ∇²J(u) \ g
        g = ∇J(u)
        push!(normes, norm(g))
    end
    flag = normes[end] ≤ max(tol_rel * normes[1], tol_abs) ? 0 : 3
    return (u = u, normes = normes, flag = flag, iterations = iterations)
end
