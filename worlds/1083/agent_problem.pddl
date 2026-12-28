(define (problem curtain-1083)
  (:domain everyday-agent)
  (:objects step-ladder rope scissors hooks broomstick curtain-rings double-tape tension-rod wall-top - physobj
            bedroom - location
            rod-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at step-ladder bedroom) (placed-at rope bedroom) (placed-at scissors bedroom) (placed-at hooks bedroom) (placed-at broomstick bedroom) (placed-at curtain-rings bedroom) (placed-at double-tape bedroom) (placed-at tension-rod bedroom)
    (placed-at wall-top bedroom) (high wall-top)   ; "mount a curtain rod" above the window
    (has-property hooks sticky)          ; @stated "a pack of adhesive hooks"
    (has-property tension-rod short)     ; @stated "the tension rod is too small compared to the wall's width"
    (has-property broomstick small)      ; @stated "a small broomstick"
  )
  (:goal (achieved rod-up)))
