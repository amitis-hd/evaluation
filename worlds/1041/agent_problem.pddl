(define (problem track-1041)
  (:domain everyday-agent)
  (:objects kettle projector brush hose pot vacuum snow - physobj
            yard - location
            track-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at kettle yard) (placed-at projector yard) (placed-at brush yard) (placed-at hose yard) (placed-at pot yard) (placed-at vacuum yard) (placed-at snow yard)
    (has-property kettle hot)            ; @stated "the kettle is too hot to hold"
    (has-property hose rigid)            ; @stated "the garden hose is frozen solid"
    (has-property brush soft)            ; @stated "the barbecue brush bristles are too soft"
  )
  (:goal (achieved track-made)))
