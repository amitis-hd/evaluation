(define (problem icecream-1904)
  (:domain everyday-oracle)
  (:objects ladle can-opener cheese-slicer mug garlic-press ice-cream tap - physobj
            kitchen - location
            ice-cream-served - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ladle kitchen) (placed-at can-opener kitchen) (placed-at cheese-slicer kitchen) (placed-at mug kitchen) (placed-at garlic-press kitchen) (placed-at ice-cream kitchen) (placed-at tap kitchen)
    (has-property ladle graspable) (has-property can-opener graspable) (has-property cheese-slicer graspable) (has-property mug graspable) (has-property garlic-press graspable)
    (has-property ladle metal) (has-property ice-cream rigid) (has-property cheese-slicer heavy) (has-property mug container)
    (in-state can-opener broken)         ; @stated "a rusty can opener"
    (has-property mug weak)              ; @stated "the plastic coffee mug is thin and cannot handle heat without deforming"
    (hot-water tap) (scoop ladle) (serve-goal ice-cream ice-cream-served)   ; @hidden
  )
  (:goal (achieved ice-cream-served)))
