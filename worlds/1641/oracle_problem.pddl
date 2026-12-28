(define (problem snow-1641)
  (:domain everyday-oracle)
  (:objects flashlight gloves umbrella cat-litter granola floor-mat car tire - physobj
            road - location
            car-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at road)
    (placed-at flashlight road) (placed-at gloves road) (placed-at umbrella road) (placed-at cat-litter road) (placed-at granola road) (placed-at floor-mat road) (placed-at car road) (placed-at tire road)
    (has-property flashlight graspable) (has-property gloves graspable) (has-property umbrella graspable) (has-property cat-litter graspable) (has-property granola graspable) (has-property floor-mat graspable)
    (has-property tire has-gap) (has-property floor-mat flexible) (has-property cat-litter granular)
    (in-state car broken)                ; @stated "your car is stuck in a ditch with 2 feet of snow"
    (has-property flashlight weak)       ; @stated "a dim flashlight with dwindling battery"
    (has-property gloves rigid)          ; @stated "a pair of gloves soaked and freezing"
    (in-state umbrella broken)           ; @stated "a torn umbrella"
    (has-property cat-litter rigid)      ; @stated "a bag of hardened clumping cat litter"
    (in-state floor-mat broken)          ; @stated "a tattered floor mat"
    (traction-mat floor-mat) (grit cat-litter)   ; @hidden
    (drive-goal car tire car-free)       ; @hidden
  )
  (:goal (achieved car-free)))
