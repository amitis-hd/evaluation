(define (problem hinge-1167)
  (:domain everyday-agent)
  (:objects tweezers floss sanitizer paper-clip watch lighter sunglasses hinge - physobj
            room - location
            hinge-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tweezers room) (placed-at floss room) (placed-at sanitizer room) (placed-at paper-clip room) (placed-at watch room) (placed-at lighter room) (placed-at sunglasses room)
    (placed-at hinge sunglasses) (part-of hinge sunglasses)
    (in-state hinge broken)              ; @stated "The hinge on your sunglasses is broken"
    (has-property sunglasses fragile)    ; @stated "susceptible to heat damage from the lighter"
  )
  (:goal (and (achieved hinge-fixed) (not (in-state sunglasses broken)))))
