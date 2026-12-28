(define (problem window-1873)
  (:domain everyday-oracle)
  (:objects gloves skateboard mop hanger slippers box handle - physobj
            room - location
            window-closed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at gloves room) (placed-at skateboard room) (placed-at mop room) (placed-at hanger room) (placed-at slippers room) (placed-at box room)
    (has-property gloves graspable) (has-property skateboard graspable) (has-property mop graspable) (has-property hanger graspable) (has-property slippers graspable) (has-property box graspable)
    (placed-at handle room) (high handle) (has-property mop long) (has-property mop rigid) (has-property hanger metal)
    (has-property handle tall)           ; @stated "The handle is positioned high and you can't reach it"
    (in-state gloves broken)             ; @stated "a pair of leather gloves, a bit cracked"
    (in-state skateboard broken)         ; @stated "a skateboard with no wheels"
    (has-property mop large)             ; @stated "can't reach between the window and its frame"
    (has-property hanger flexible)       ; @stated "a thin, flexible, metal coat hanger"
    (has-property slippers soft)         ; @stated "a plush pair of slippers that provide no extended reach"
    (has-property box weak)              ; @stated "the sides are a bit wilted"
    (ties-to hanger mop) (hook-when-modified hanger) (needs-hook handle) (close-goal handle window-closed)   ; @hidden
  )
  (:goal (achieved window-closed)))
