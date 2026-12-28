(define (problem wick-1098)
  (:domain everyday-agent)
  (:objects string paper-towel rubber-band pen cork water-bottle - physobj
            table - location
            bottle-emptied - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at string table) (placed-at paper-towel table) (placed-at rubber-band table) (placed-at pen table) (placed-at cork table) (placed-at water-bottle table)
    (has-property string large)          ; @stated "the string is too thick to fit in the mouth of the water bottle"
  )
  (:goal (achieved bottle-emptied)))
