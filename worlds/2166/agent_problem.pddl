(define (problem pegs-2166)
  (:domain everyday-agent)
  (:objects forks map dry-bag hammer compass guy-line sand - physobj
            beach - location
            tent-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at forks beach) (placed-at map beach) (placed-at dry-bag beach) (placed-at hammer beach) (placed-at compass beach) (placed-at guy-line beach) (placed-at sand beach)
    (has-property forks fragile)         ; @stated "the forks are too weak and brittle to penetrate the wet sandy ground"
    (has-property sand liquid)           ; @stated "the wet and sandy soil"
  )
  (:goal (achieved tent-secured)))
