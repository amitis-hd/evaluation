(define (problem flip-1415)
  (:domain everyday-agent)
  (:objects fan seashells kite hangers foil beach-ball sunblock phone gloves burgers - physobj
            grill - location
            burgers-flipped - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at grill)
    (placed-at fan grill) (placed-at seashells grill) (placed-at kite grill) (placed-at hangers grill) (placed-at foil grill) (placed-at beach-ball grill) (placed-at sunblock grill) (placed-at phone grill) (placed-at gloves grill) (placed-at burgers grill)
    (has-property hangers rigid)         ; @stated "hulking metal coat hangers too thick to shape by hand"
    (has-property foil thin)             ; @stated "a thin roll of baking foil"
    (has-property gloves weak)           ; @stated "safety gloves that quickly overheat and melt"
  )
  (:goal (achieved burgers-flipped)))
