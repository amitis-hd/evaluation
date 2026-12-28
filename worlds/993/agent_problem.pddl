(define (problem ice-993)
  (:domain everyday-agent)
  (:objects quilt folding-chair cooler hose flashlight kiddie-pool foil ice-sculpture - physobj
            yard - location
            sculpture-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at quilt yard) (placed-at folding-chair yard) (placed-at cooler yard) (placed-at hose yard) (placed-at flashlight yard) (placed-at kiddie-pool yard) (placed-at foil yard) (placed-at ice-sculpture yard)
    (has-property quilt large)           ; @stated "a large quilt"
    (has-property ice-sculpture large)   ; @stated "a large ice sculpture"
    (in-state kiddie-pool broken)        ; @stated "The small plastic pool has a hole in it and leaks water"
  )
  (:goal (achieved sculpture-cold)))
