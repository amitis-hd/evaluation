(define (problem tank-352)
  (:domain everyday-agent)
  (:objects bottle duct-tape coffee-filters funnel hairdryer stockings tank tank-water - physobj
            room - location
            water-clear - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at bottle room) (placed-at duct-tape room) (placed-at coffee-filters room) (placed-at funnel room)
    (placed-at hairdryer room) (placed-at stockings room) (placed-at tank room) (inside tank-water tank)
    (has-property coffee-filters small)   ; @stated "tiny coffee filters"
  )
  (:goal (achieved water-clear)))
