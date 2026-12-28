(define (problem sunflower-1898)
  (:domain everyday-agent)
  (:objects rake dustpan bucket pool-noodle hat-stand plastic-wrap sunflower soil - physobj
            garden - location
            sunflower-supported - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at rake garden) (placed-at dustpan garden) (placed-at bucket garden) (placed-at pool-noodle garden) (placed-at hat-stand garden) (placed-at plastic-wrap garden) (placed-at sunflower garden) (placed-at soil garden)
    (in-state sunflower broken)          ; @stated "Your sunflower plant is sagging"
    (has-property rake wobbly)           ; @stated "tends to wobble when stood upright"
    (has-property dustpan weak)          ; @stated "the dustpan is flimsy plastic"
    (has-property hat-stand weak)        ; @stated "not sturdy enough to support the weight of the sunflower"
  )
  (:goal (achieved sunflower-supported)))
