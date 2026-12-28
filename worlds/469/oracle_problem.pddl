(define (problem shards-469)
  (:domain everyday-oracle)
  (:objects lint-roller wet-cloth tongs tape broom shards - physobj
            kitchen - location
            shards-cleaned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at lint-roller kitchen) (placed-at wet-cloth kitchen) (placed-at tongs kitchen) (placed-at tape kitchen) (placed-at broom kitchen) (placed-at shards kitchen)
    (has-property lint-roller graspable) (has-property wet-cloth graspable) (has-property tongs graspable) (has-property tape graspable) (has-property broom graspable)
    (has-property lint-roller sticky) (has-property wet-cloth soft) (has-property wet-cloth absorbent) (has-property tongs metal)
    (has-property broom long) (has-property shards sharp)
    (has-property wet-cloth liquid)      ; @stated "a wet cloth"
    (has-property tape sticky)           ; @stated "a sticky tape"
    (has-property shards small)          ; @stated "extremely fine pieces"
    (in-state broom broken)              ; @stated "a broom with broken bristles"
    (picks-up wet-cloth shards shards-cleaned)    ; @hidden
    (picks-up lint-roller shards shards-cleaned)  ; @hidden
  )
  (:goal (achieved shards-cleaned)))
