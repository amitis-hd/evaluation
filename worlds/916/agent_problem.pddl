(define (problem candle-916)
  (:domain everyday-agent)
  (:objects candle lunchbox knitting-needles foam-cup toy-car foil paper-fan glasses water-bottle - physobj
            room - location
            light-boosted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at candle room) (placed-at lunchbox room) (placed-at knitting-needles room) (placed-at foam-cup room) (placed-at toy-car room) (placed-at foil room) (placed-at paper-fan room) (placed-at glasses room) (placed-at water-bottle room)
    (has-property candle small)          ; @stated "a small candle"
    (has-property glasses wobbly)        ; @stated "The glasses have a curved surface and cannot sit flat"
  )
  (:goal (achieved light-boosted)))
