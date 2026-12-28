(define (problem wine-1745)
  (:domain everyday-oracle)
  (:objects rubber-bands towels jeans shower-cap plates bottles cooler - physobj
            cellar - location
            bottles-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at cellar)
    (placed-at rubber-bands cellar) (placed-at towels cellar) (placed-at jeans cellar) (placed-at shower-cap cellar) (placed-at plates cellar) (placed-at bottles cellar) (placed-at cooler cellar)
    (has-property rubber-bands graspable) (has-property towels graspable) (has-property jeans graspable) (has-property shower-cap graspable) (has-property plates graspable) (has-property bottles graspable)
    (has-property cooler container) (has-property towels flexible) (has-property rubber-bands flexible) (has-property bottles fragile) (has-property bottles precious)
    (has-property towels thin)           ; @stated "the towels you own are thin beach towels"
    (has-property jeans small)           ; @stated "too constricting to wrap around the thick wine bottles"
    (has-property shower-cap small)      ; @stated "too constricting to wrap around the thick wine bottles"
    (has-property plates weak)           ; @stated "the paper plates could easily tear"
    (pads-when-folded towels bottles)    ; @hidden
    (pack-goal cooler bottles-packed)    ; @hidden
  )
  (:goal (achieved bottles-packed)))
