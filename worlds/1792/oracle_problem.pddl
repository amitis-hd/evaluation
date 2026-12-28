(define (problem fountain-1792)
  (:domain everyday-oracle)
  (:objects frisbee foam-board water-bottle pump cap sunglasses pond - physobj
            park - location
            fountain-on - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at frisbee park) (placed-at foam-board park) (placed-at water-bottle park) (placed-at pump park) (placed-at cap park) (placed-at sunglasses park)
    (has-property frisbee graspable) (has-property foam-board graspable) (has-property water-bottle graspable) (has-property pump graspable) (has-property cap graspable) (has-property sunglasses graspable)
    (placed-at pond park) (has-property frisbee rigid) (has-property pump electric)
    (has-property water-bottle small)    ; @stated "The water bottle has a small opening, not allowing the pump to fit in"
    (has-property foam-board weak)       ; @stated "incredibly thin and bendable, unable to support the weight of the pump"
    (float frisbee) (pump-of pump) (pond-site pond fountain-on)   ; @hidden
  )
  (:goal (achieved fountain-on)))
