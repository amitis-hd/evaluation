(define (problem wick-1098)
  (:domain everyday-oracle)
  (:objects string paper-towel rubber-band pen cork water-bottle - physobj
            table - location
            bottle-emptied - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at string table) (placed-at paper-towel table) (placed-at rubber-band table) (placed-at pen table) (placed-at cork table) (placed-at water-bottle table)
    (has-property string graspable) (has-property paper-towel graspable) (has-property rubber-band graspable) (has-property pen graspable) (has-property cork graspable) (has-property water-bottle graspable)
    (has-property water-bottle container) (has-property water-bottle has-gap) (has-property paper-towel absorbent) (has-property paper-towel flexible)
    (has-property cork soft) (has-property rubber-band flexible)
    (has-property string large)          ; @stated "the string is too thick to fit in the mouth of the water bottle"
    (fits-gap paper-towel water-bottle)  ; @hidden
    (wicks-when-twisted paper-towel water-bottle bottle-emptied)   ; @hidden
    (no-touch water-bottle)              ; @hidden
  )
  (:goal (achieved bottle-emptied)))
