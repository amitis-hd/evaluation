(define (problem guitar-981)
  (:domain everyday-agent)
  (:objects tape-measure safety-pins silk-scraps rubber-bands socks scissors foam guitar bag - physobj
            room - location
            guitar-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tape-measure room) (placed-at safety-pins room) (placed-at silk-scraps room) (placed-at rubber-bands room) (placed-at socks room) (placed-at scissors room) (placed-at foam room) (placed-at guitar room) (placed-at bag room)
    (has-property guitar large)          ; @stated "your large guitar"
    (has-property bag small)             ; @stated "a bag that's slightly too small"
    (in-state scissors broken)           ; @stated "a broken scissor"
  )
  (:goal (achieved guitar-packed)))
