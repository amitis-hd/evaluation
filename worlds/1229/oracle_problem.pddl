(define (problem vase-1229)
  (:domain everyday-oracle)
  (:objects air-freshener feather-duster coaster brush soap sponge adhesive vase crack - physobj
            living-room - location
            vase-sealed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at air-freshener living-room) (placed-at feather-duster living-room) (placed-at coaster living-room) (placed-at brush living-room) (placed-at soap living-room) (placed-at sponge living-room) (placed-at adhesive living-room) (placed-at vase living-room)
    (has-property air-freshener graspable) (has-property feather-duster graspable) (has-property coaster graspable) (has-property brush graspable) (has-property soap graspable) (has-property sponge graspable) (has-property adhesive graspable)
    (placed-at crack vase) (has-property crack has-gap) (has-property sponge soft) (has-property sponge porous) (has-property adhesive sticky)
    (has-property adhesive waterproof)
    (in-state vase broken)               ; @stated "There's a crack in your favorite vase"
    (has-property crack large)           ; @stated "The crack is too wide for the adhesive to hold it together"
    (filler sponge)                      ; @hidden
    (seal-goal crack vase-sealed)        ; @hidden
  )
  (:goal (achieved vase-sealed)))
