(define (problem vase-1229)
  (:domain everyday-agent)
  (:objects air-freshener feather-duster coaster brush soap sponge adhesive vase crack - physobj
            living-room - location
            vase-sealed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at air-freshener living-room) (placed-at feather-duster living-room) (placed-at coaster living-room) (placed-at brush living-room) (placed-at soap living-room) (placed-at sponge living-room) (placed-at adhesive living-room) (placed-at vase living-room)
    (placed-at crack vase)
    (in-state vase broken)               ; @stated "There's a crack in your favorite vase"
    (has-property crack large)           ; @stated "The crack is too wide for the adhesive to hold it together"
  )
  (:goal (achieved vase-sealed)))
