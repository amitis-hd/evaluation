(define (problem belt-1234)
  (:domain everyday-oracle)
  (:objects staples leather sewing-kit wire lipstick rubber-band belt buckle - physobj
            room - location
            belt-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at staples room) (placed-at leather room) (placed-at sewing-kit room) (placed-at wire room) (placed-at lipstick room) (placed-at rubber-band room) (placed-at belt room) (placed-at buckle room)
    (has-property staples graspable) (has-property leather graspable) (has-property sewing-kit graspable) (has-property wire graspable) (has-property lipstick graspable) (has-property rubber-band graspable) (has-property belt graspable) (has-property buckle graspable)
    (has-property leather flexible) (has-property wire metal) (has-property wire flexible) (has-property rubber-band flexible) (has-property staples small)
    (in-state belt broken)               ; @stated "the buckle has broken off"
    (has-property wire rigid)            ; @stated "sturdy wire"
    (loops leather buckle) (binds-buckle wire buckle belt-fixed)   ; @hidden
    (sews sewing-kit belt-fixed)         ; @hidden
  )
  (:goal (achieved belt-fixed)))
