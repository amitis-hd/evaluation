(define (problem rodents-390)
  (:domain everyday-agent)
  (:objects tongs golf-club duster string shoebox peanuts water-bottle candle notebook eraser couch lining rodents - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tongs room) (placed-at golf-club room) (placed-at duster room) (placed-at string room)
    (placed-at shoebox room) (placed-at peanuts room) (placed-at water-bottle room) (placed-at candle room)
    (placed-at notebook room) (placed-at eraser room) (placed-at couch room) (placed-at lining couch)
    (in-gap rodents lining) (out-of-reach rodents)        ; "a nest in your living room couch's lining"
  )
  (:goal (and (inside rodents shoebox) (not (in-state rodents broken)))))
