(define (problem sink-501)
  (:domain everyday-oracle)
  (:objects putty-knife duct-tape dish-soap rubber-bands zip-tie gloves pipe - physobj
            kitchen - location
            leak-stopped - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at putty-knife kitchen) (placed-at duct-tape kitchen) (placed-at dish-soap kitchen) (placed-at rubber-bands kitchen) (placed-at zip-tie kitchen) (placed-at gloves kitchen) (placed-at pipe kitchen)
    (has-property putty-knife graspable) (has-property duct-tape graspable) (has-property dish-soap graspable) (has-property rubber-bands graspable) (has-property zip-tie graspable) (has-property gloves graspable)
    (has-property duct-tape sticky) (has-property rubber-bands flexible) (has-property gloves flexible) (has-property gloves waterproof)
    (has-property dish-soap liquid) (has-property putty-knife thin) (has-property putty-knife blunt) (has-property zip-tie long)
    (has-property pipe has-gap)            ; @stated "The hole in the sink pipe"
    (has-property zip-tie large)           ; @stated "a large zip-tie"
    (patch-for gloves pipe)                ; @hidden
    (binds duct-tape) (binds zip-tie) (binds rubber-bands)   ; @hidden
    (leak-goal pipe leak-stopped)          ; @hidden
  )
  (:goal (achieved leak-stopped)))
