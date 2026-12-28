(define (problem seedlings-1063)
  (:domain everyday-agent)
  (:objects cup spoon marker plastic-wrap knife scissors egg-carton plate water-bottle seeds - physobj
            kitchen - location
            seedlings-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cup kitchen) (placed-at spoon kitchen) (placed-at marker kitchen) (placed-at plastic-wrap kitchen) (placed-at knife kitchen) (placed-at scissors kitchen) (placed-at egg-carton kitchen) (placed-at plate kitchen) (placed-at water-bottle kitchen) (placed-at seeds kitchen)
    (has-property egg-carton short)      ; @stated "deeper than the wells in an egg carton"
  )
  (:goal (achieved seedlings-planted)))
