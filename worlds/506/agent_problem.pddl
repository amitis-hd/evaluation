(define (problem musty-506)
  (:domain everyday-agent)
  (:objects pantyhose crockpot essential-oil dryer-sheets soda-box baking-soda lemons - physobj
            apartment - location
            room-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at apartment)
    (placed-at pantyhose apartment) (placed-at crockpot apartment) (placed-at essential-oil apartment) (placed-at dryer-sheets apartment) (placed-at soda-box apartment) (placed-at lemons apartment) (inside baking-soda soda-box)
    (has-property crockpot small)          ; @stated "The crockpot is too small"
  )
  (:goal (achieved room-fresh)))
