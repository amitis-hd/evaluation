(define (problem aircon-1940)
  (:domain everyday-oracle)
  (:objects suitcase newspaper hair-dryer hand-towel sewing-kit wrapper ac - physobj
            suite - location
            room-comfortable - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at suite)
    (placed-at suitcase suite) (placed-at newspaper suite) (placed-at hair-dryer suite) (placed-at hand-towel suite) (placed-at sewing-kit suite) (placed-at wrapper suite)
    (has-property suitcase graspable) (has-property newspaper graspable) (has-property hair-dryer graspable) (has-property hand-towel graspable) (has-property sewing-kit graspable) (has-property wrapper graspable)
    (placed-at ac suite) (high ac) (has-property ac has-gap) (has-property suitcase supports-weight) (has-property newspaper flexible) (has-property newspaper large)
    (has-property ac tall)               ; @stated "the AC unit is mounted very high, making it unreachable"
    (has-property suitcase rigid)        ; @stated "a hard-shelled suitcase"
    (has-property hair-dryer weak)       ; @stated "a compact hair dryer that only emits warm air"
    (has-property hand-towel small)      ; @stated "a small hand towel"
    (has-property wrapper thin)          ; @stated "a thin plastic wrapper"
    (deflector-when-folded newspaper) (vent-goal ac room-comfortable)   ; @hidden
  )
  (:goal (achieved room-comfortable)))
