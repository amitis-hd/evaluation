(define (problem funnel-1971)
  (:domain everyday-oracle)
  (:objects envelope safety-pin scissors fabric binder-clip sticky-note salt grinder - physobj
            kitchen - location
            grinder-filled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at envelope kitchen) (placed-at safety-pin kitchen) (placed-at scissors kitchen) (placed-at fabric kitchen) (placed-at binder-clip kitchen) (placed-at sticky-note kitchen) (placed-at salt kitchen) (placed-at grinder kitchen)
    (has-property envelope graspable) (has-property safety-pin graspable) (has-property scissors graspable) (has-property fabric graspable) (has-property binder-clip graspable) (has-property sticky-note graspable) (has-property salt graspable)
    (has-property grinder has-gap) (has-property grinder container) (has-property scissors sharp) (has-property salt granular) (has-property envelope flexible)
    (has-property envelope openable)
    (has-property sticky-note small)     ; @stated "The sheet of paper is too small to form a functional funnel"
    (funnel-when-cut envelope) (needs-cutting envelope) (fill-goal grinder grinder-filled)   ; @hidden
  )
  (:goal (achieved grinder-filled)))
