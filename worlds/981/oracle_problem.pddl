(define (problem guitar-981)
  (:domain everyday-oracle)
  (:objects tape-measure safety-pins silk-scraps rubber-bands socks scissors foam guitar bag - physobj
            room - location
            guitar-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tape-measure room) (placed-at safety-pins room) (placed-at silk-scraps room) (placed-at rubber-bands room) (placed-at socks room) (placed-at scissors room) (placed-at foam room) (placed-at guitar room) (placed-at bag room)
    (has-property tape-measure graspable) (has-property safety-pins graspable) (has-property silk-scraps graspable) (has-property rubber-bands graspable) (has-property socks graspable) (has-property scissors graspable) (has-property foam graspable) (has-property guitar graspable) (has-property bag graspable)
    (has-property foam soft) (has-property socks soft) (has-property rubber-bands flexible) (has-property silk-scraps flexible) (has-property silk-scraps thin)
    (has-property bag container) (has-property guitar fragile) (has-property safety-pins sharp)
    (has-property guitar large)          ; @stated "your large guitar"
    (has-property bag small)             ; @stated "a bag that's slightly too small"
    (in-state scissors broken)           ; @stated "a broken scissor"
    (cushions foam guitar)               ; @hidden
    (holds-on rubber-bands)              ; @hidden
    (caps socks guitar)                  ; @hidden
    (pack-goal guitar bag guitar-packed) ; @hidden
  )
  (:goal (achieved guitar-packed)))
