(define (problem hair-1339)
  (:domain everyday-agent)
  (:objects cardboard broken-comb toothbrush rubber-band towel hair-dryer fork sunblock hair - physobj
            hut - location
            hair-styled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hut)
    (placed-at cardboard hut) (placed-at broken-comb hut) (placed-at toothbrush hut) (placed-at rubber-band hut) (placed-at towel hut) (placed-at hair-dryer hut) (placed-at fork hut) (placed-at sunblock hut) (placed-at hair hut)
    (in-state broken-comb broken)        ; @stated "a broken comb"
  )
  (:goal (achieved hair-styled)))
