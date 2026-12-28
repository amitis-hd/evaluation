(define (problem sunflower-1898)
  (:domain everyday-oracle)
  (:objects rake dustpan bucket pool-noodle hat-stand plastic-wrap sunflower soil - physobj
            garden - location
            sunflower-supported - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at rake garden) (placed-at dustpan garden) (placed-at bucket garden) (placed-at pool-noodle garden) (placed-at hat-stand garden) (placed-at plastic-wrap garden) (placed-at sunflower garden) (placed-at soil garden)
    (has-property rake graspable) (has-property dustpan graspable) (has-property bucket graspable) (has-property pool-noodle graspable) (has-property hat-stand graspable) (has-property plastic-wrap graspable)
    (has-property soil has-gap) (has-property rake long) (has-property plastic-wrap flexible) (has-property pool-noodle soft)
    (in-state sunflower broken)          ; @stated "Your sunflower plant is sagging"
    (has-property rake wobbly)           ; @stated "tends to wobble when stood upright"
    (has-property dustpan weak)          ; @stated "the dustpan is flimsy plastic"
    (has-property hat-stand weak)        ; @stated "not sturdy enough to support the weight of the sunflower"
    (stake-when-buried rake) (tie-when-twisted plastic-wrap) (support-goal sunflower sunflower-supported)   ; @hidden
  )
  (:goal (achieved sunflower-supported)))
