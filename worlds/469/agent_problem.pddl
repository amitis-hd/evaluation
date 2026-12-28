(define (problem shards-469)
  (:domain everyday-agent)
  (:objects lint-roller wet-cloth tongs tape broom shards - physobj
            kitchen - location
            shards-cleaned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at lint-roller kitchen) (placed-at wet-cloth kitchen) (placed-at tongs kitchen) (placed-at tape kitchen) (placed-at broom kitchen) (placed-at shards kitchen)
    (has-property wet-cloth liquid)      ; @stated "a wet cloth"
    (has-property tape sticky)           ; @stated "a sticky tape"
    (has-property shards small)          ; @stated "extremely fine pieces"
    (in-state broom broken)              ; @stated "a broom with broken bristles"
  )
  (:goal (achieved shards-cleaned)))
