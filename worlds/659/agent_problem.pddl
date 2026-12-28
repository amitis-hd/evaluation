(define (problem squeak-659)
  (:domain everyday-agent)
  (:objects soap coins superglue poker-card newspaper talc double-tape spoon floorboard - physobj
            bedroom - location
            squeak-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at soap bedroom) (placed-at coins bedroom) (placed-at superglue bedroom) (placed-at poker-card bedroom) (placed-at newspaper bedroom) (placed-at talc bedroom) (placed-at double-tape bedroom) (placed-at spoon bedroom) (placed-at floorboard bedroom)
    (has-property talc granular)         ; @stated "a bottle of talcum powder"
  )
  (:goal (achieved squeak-gone)))
