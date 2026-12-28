(define (problem outlet-1668)
  (:domain everyday-agent)
  (:objects paint compound paintbrush putty-knife screwdriver level gloves wall-hole outlet - physobj
            room - location
            outlet-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at paint room) (placed-at compound room) (placed-at paintbrush room) (placed-at putty-knife room) (placed-at screwdriver room) (placed-at level room) (placed-at gloves room) (placed-at wall-hole room)
    (in-gap outlet wall-hole) (out-of-reach outlet)   ; "Your power outlet has fallen into the old plaster wall"
    (has-property wall-hole large)       ; @stated "the hole around the power outlet is too large for the joint compound"
    (has-property paintbrush large)      ; @stated "the paintbrush might be too big"
  )
  (:goal (achieved outlet-fixed)))
