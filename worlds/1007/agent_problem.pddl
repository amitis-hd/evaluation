(define (problem splash-1007)
  (:domain everyday-agent)
  (:objects pool-noodle skateboard frying-pan cardboard barbell bamboo-stick life-jacket rock water-balloon - physobj
            poolside - location
            splash-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at poolside)
    (placed-at pool-noodle poolside) (placed-at skateboard poolside) (placed-at frying-pan poolside) (placed-at cardboard poolside) (placed-at barbell poolside) (placed-at bamboo-stick poolside) (placed-at life-jacket poolside) (placed-at rock poolside) (placed-at water-balloon poolside)
    (has-property rock heavy)            ; @stated "a heavy rock"
    (has-property barbell heavy)         ; @stated "the barbell is too heavy"
    (has-property bamboo-stick weak)     ; @stated "The stick is too weak"
    (has-property life-jacket soft)      ; @stated "the life jacket isn't firm enough"
    (has-property pool-noodle flexible)  ; @stated "the pool noodle is too bendy"
  )
  (:goal (achieved splash-made)))
