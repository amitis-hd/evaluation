(define (problem ice-993)
  (:domain everyday-oracle)
  (:objects quilt folding-chair cooler hose flashlight kiddie-pool foil ice-sculpture - physobj
            yard - location
            sculpture-cold - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at quilt yard) (placed-at folding-chair yard) (placed-at cooler yard) (placed-at hose yard) (placed-at flashlight yard) (placed-at kiddie-pool yard) (placed-at foil yard) (placed-at ice-sculpture yard)
    (has-property quilt graspable) (has-property folding-chair graspable) (has-property cooler graspable) (has-property hose graspable) (has-property flashlight graspable) (has-property kiddie-pool graspable) (has-property foil graspable)
    (has-property quilt soft) (has-property foil flexible) (has-property foil metal) (has-property cooler container) (has-property cooler small)
    (has-property kiddie-pool container) (has-property flashlight electric) (has-property ice-sculpture fragile)
    (has-property quilt large)           ; @stated "a large quilt"
    (has-property ice-sculpture large)   ; @stated "a large ice sculpture"
    (in-state kiddie-pool broken)        ; @stated "The small plastic pool has a hole in it and leaks water"
    (reflects foil)                      ; @hidden
    (insulates quilt)                    ; @hidden
    (cold-goal ice-sculpture sculpture-cold)   ; @hidden
  )
  (:goal (achieved sculpture-cold)))
