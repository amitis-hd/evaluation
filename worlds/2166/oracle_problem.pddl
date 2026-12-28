(define (problem pegs-2166)
  (:domain everyday-oracle)
  (:objects forks map dry-bag hammer compass guy-line sand - physobj
            beach - location
            tent-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at forks beach) (placed-at map beach) (placed-at dry-bag beach) (placed-at hammer beach) (placed-at compass beach) (placed-at guy-line beach) (placed-at sand beach)
    (has-property forks graspable) (has-property map graspable) (has-property dry-bag graspable) (has-property hammer graspable) (has-property compass graspable) (has-property guy-line graspable)
    (has-property sand has-gap) (has-property sand soft) (has-property guy-line flexible) (has-property dry-bag container) (has-property dry-bag waterproof) (has-property hammer heavy)
    (has-property forks fragile)         ; @stated "the forks are too weak and brittle to penetrate the wet sandy ground"
    (has-property sand liquid)           ; @stated "the wet and sandy soil"
    (fill sand) (guy guy-line) (deadman dry-bag) (anchor-goal tent-secured)   ; @hidden
  )
  (:goal (achieved tent-secured)))
