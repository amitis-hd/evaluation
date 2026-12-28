(define (problem funnel-1971)
  (:domain everyday-agent)
  (:objects envelope safety-pin scissors fabric binder-clip sticky-note salt grinder - physobj
            kitchen - location
            grinder-filled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at envelope kitchen) (placed-at safety-pin kitchen) (placed-at scissors kitchen) (placed-at fabric kitchen) (placed-at binder-clip kitchen) (placed-at sticky-note kitchen) (placed-at salt kitchen) (placed-at grinder kitchen)
    (has-property sticky-note small)     ; @stated "The sheet of paper is too small to form a functional funnel"
  )
  (:goal (achieved grinder-filled)))
