(define (problem outlet-1668)
  (:domain everyday-oracle)
  (:objects paint compound paintbrush putty-knife screwdriver level gloves wall-hole outlet - physobj
            room - location
            outlet-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at paint room) (placed-at compound room) (placed-at paintbrush room) (placed-at putty-knife room) (placed-at screwdriver room) (placed-at level room) (placed-at gloves room) (placed-at wall-hole room)
    (has-property paint graspable) (has-property compound graspable) (has-property paintbrush graspable) (has-property putty-knife graspable) (has-property screwdriver graspable) (has-property level graspable) (has-property gloves graspable)
    (in-gap outlet wall-hole) (out-of-reach outlet)   ; "Your power outlet has fallen into the old plaster wall"
    (has-property outlet graspable) (has-property wall-hole has-gap) (has-property screwdriver metal) (has-property compound soft) (has-property putty-knife thin)
    (has-property paint liquid)
    (has-property wall-hole large)       ; @stated "the hole around the power outlet is too large for the joint compound"
    (has-property paintbrush large)      ; @stated "the paintbrush might be too big"
    (spreader putty-knife) (filler compound) (fixer screwdriver)   ; @hidden
    (fix-goals wall-hole outlet outlet-fixed)   ; @hidden
  )
  (:goal (achieved outlet-fixed)))
