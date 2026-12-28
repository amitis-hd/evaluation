(define (problem icecream-1904)
  (:domain everyday-agent)
  (:objects ladle can-opener cheese-slicer mug garlic-press ice-cream tap - physobj
            kitchen - location
            ice-cream-served - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ladle kitchen) (placed-at can-opener kitchen) (placed-at cheese-slicer kitchen) (placed-at mug kitchen) (placed-at garlic-press kitchen) (placed-at ice-cream kitchen) (placed-at tap kitchen)
    (in-state can-opener broken)         ; @stated "a rusty can opener"
    (has-property mug weak)              ; @stated "the plastic coffee mug is thin and cannot handle heat without deforming"
  )
  (:goal (achieved ice-cream-served)))
