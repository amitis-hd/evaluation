(define (problem centre-502)
  (:domain everyday-agent)
  (:objects glass-bowl candles driftwood pebbles scarf magazines table - physobj
            dining-room - location
            centrepiece-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at dining-room)
    (placed-at glass-bowl dining-room) (placed-at candles dining-room) (placed-at driftwood dining-room) (placed-at pebbles dining-room) (placed-at scarf dining-room) (placed-at magazines dining-room) (placed-at table dining-room)
    (has-property magazines fragile)       ; @stated "The old magazines are too fragile to be stacked"
    (has-property candles large)           ; @stated "the candles are too large to fit in the glass bowl"
  )
  (:goal (achieved centrepiece-made)))
