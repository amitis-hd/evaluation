(define (problem flip-1415)
  (:domain everyday-oracle)
  (:objects fan seashells kite hangers foil beach-ball sunblock phone gloves burgers - physobj
            grill - location
            burgers-flipped - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at grill)
    (placed-at fan grill) (placed-at seashells grill) (placed-at kite grill) (placed-at hangers grill) (placed-at foil grill) (placed-at beach-ball grill) (placed-at sunblock grill) (placed-at phone grill) (placed-at gloves grill) (placed-at burgers grill)
    (has-property fan graspable) (has-property seashells graspable) (has-property kite graspable) (has-property hangers graspable) (has-property foil graspable) (has-property beach-ball graspable) (has-property sunblock graspable) (has-property phone graspable) (has-property gloves graspable)
    (has-property burgers hot) (has-property foil flexible) (has-property foil metal) (has-property seashells rigid) (has-property phone electric)
    (has-property hangers rigid)         ; @stated "hulking metal coat hangers too thick to shape by hand"
    (has-property foil thin)             ; @stated "a thin roll of baking foil"
    (has-property gloves weak)           ; @stated "safety gloves that quickly overheat and melt"
    (flips-when-folded foil burgers burgers-flipped)   ; @hidden
  )
  (:goal (achieved burgers-flipped)))
