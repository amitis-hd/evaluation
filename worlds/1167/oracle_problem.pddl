(define (problem hinge-1167)
  (:domain everyday-oracle)
  (:objects tweezers floss sanitizer paper-clip watch lighter sunglasses hinge - physobj
            room - location
            hinge-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tweezers room) (placed-at floss room) (placed-at sanitizer room) (placed-at paper-clip room) (placed-at watch room) (placed-at lighter room) (placed-at sunglasses room)
    (has-property tweezers graspable) (has-property floss graspable) (has-property sanitizer graspable) (has-property paper-clip graspable) (has-property watch graspable) (has-property lighter graspable) (has-property sunglasses graspable)
    (placed-at hinge sunglasses) (part-of hinge sunglasses) (has-property hinge has-gap) (has-property paper-clip metal) (has-property paper-clip thin)
    (has-property floss flexible) (has-property floss thin) (has-property sanitizer liquid) (has-property lighter hot)
    (in-state hinge broken)              ; @stated "The hinge on your sunglasses is broken"
    (has-property sunglasses fragile)    ; @stated "susceptible to heat damage from the lighter"
    (pin-when-modified paper-clip hinge hinge-fixed)   ; @hidden
    (ties-hinge floss hinge hinge-fixed) ; @hidden
    (melts lighter sunglasses)           ; @hidden
  )
  (:goal (and (achieved hinge-fixed) (not (in-state sunglasses broken)))))
