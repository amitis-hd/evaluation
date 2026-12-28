(define (problem prune-1894)
  (:domain everyday-oracle)
  (:objects oven-mitt towel duct-tape socks tongs rubber-bands pruners gloves roses - physobj
            garden - location
            roses-pruned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at oven-mitt garden) (placed-at towel garden) (placed-at duct-tape garden) (placed-at socks garden) (placed-at tongs garden) (placed-at rubber-bands garden) (placed-at pruners garden) (placed-at gloves garden) (placed-at roses garden)
    (has-property oven-mitt graspable) (has-property towel graspable) (has-property duct-tape graspable) (has-property socks graspable) (has-property tongs graspable) (has-property rubber-bands graspable) (has-property pruners graspable) (has-property gloves graspable)
    (has-property pruners sharp) (has-property oven-mitt soft) (has-property roses sharp)
    (in-state gloves broken)             ; @stated "your gloves have a hole in the palm area"
    (has-property towel weak)            ; @stated "a towel that is thin and worn-out"
    (has-property duct-tape weak)        ; @stated "a roll of duct tape that lost its stickiness"
    (has-property socks thin)            ; @stated "nylon socks that are very thin material"
    (has-property rubber-bands weak)     ; @stated "a pair of rubber bands that have lost their elasticity"
    (has-property oven-mitt large)       ; @stated "the fabric of the oven mitt is too thick for the duct tape to cling onto"
    (guard tongs) (guard oven-mitt) (cutter pruners) (prune-goal roses roses-pruned)   ; @hidden
  )
  (:goal (achieved roses-pruned)))
