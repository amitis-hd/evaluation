(define (problem strap-2045)
  (:domain everyday-agent)
  (:objects gum tin-can scarf safety-pin paracord carabiner strap - physobj
            trail - location
            strap-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at gum trail) (placed-at tin-can trail) (placed-at scarf trail) (placed-at safety-pin trail) (placed-at paracord trail) (placed-at carabiner trail) (placed-at strap trail)
    (in-state strap broken)              ; @stated "your heavy-duty backpack's strap has given way"
    (has-property paracord short)        ; @stated "a piece of paracord about one foot long"
  )
  (:goal (achieved strap-fixed)))
