(define (problem curtain-1083)
  (:domain everyday-oracle)
  (:objects step-ladder rope scissors hooks broomstick curtain-rings double-tape tension-rod wall-top - physobj
            bedroom - location
            rod-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at step-ladder bedroom) (placed-at rope bedroom) (placed-at scissors bedroom) (placed-at hooks bedroom) (placed-at broomstick bedroom) (placed-at curtain-rings bedroom) (placed-at double-tape bedroom) (placed-at tension-rod bedroom)
    (has-property step-ladder graspable) (has-property rope graspable) (has-property scissors graspable) (has-property hooks graspable) (has-property broomstick graspable) (has-property curtain-rings graspable) (has-property double-tape graspable) (has-property tension-rod graspable)
    (placed-at wall-top bedroom) (high wall-top)   ; "mount a curtain rod" above the window
    (has-property step-ladder supports-weight) (has-property step-ladder stable) (has-property rope flexible) (has-property rope long) (has-property double-tape sticky)
    (has-property hooks sticky)          ; @stated "a pack of adhesive hooks"
    (has-property tension-rod short)     ; @stated "the tension rod is too small compared to the wall's width"
    (has-property broomstick small)      ; @stated "a small broomstick"
    (mounts hooks wall-top)              ; @hidden
    (rail rope rod-up)                   ; @hidden
  )
  (:goal (achieved rod-up)))
