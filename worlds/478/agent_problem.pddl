(define (problem pillow-478)
  (:domain everyday-agent)
  (:objects water-bottle book towel pot float socks clothes lantern dry-bag - physobj
            camp - location
            pillow-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at water-bottle camp) (placed-at book camp) (placed-at towel camp) (placed-at pot camp) (placed-at float camp) (placed-at socks camp) (placed-at clothes camp) (placed-at lantern camp) (placed-at dry-bag camp)
    (has-property water-bottle container)   ; @stated "an empty water bottle"
    (has-property dry-bag large)            ; @stated "a large dry bag"
    (has-property float small)              ; @stated "a small inflatable float"
    (in-state float broken)                 ; @stated "with a slow leak"
  )
  (:goal (achieved pillow-made)))
