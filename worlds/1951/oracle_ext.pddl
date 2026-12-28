; 1951: holding a concert spot on a windy day.
(define (extension spot-1951)
  (:predicates (marker ?m - physobj) (peg-when-folded ?p - physobj) (spot-goal ?s - physobj ?g - goal))
  (:refine putdown
    :effect (when (has-property ?o precious) (in-state ?o broken)))
  (:refine insertObjectIntoGap
    :effect (forall (?m - physobj ?g - goal)
              (when (and (peg-when-folded ?i) (in-state ?i folded) (marker ?m) (placed-at ?m ?obstacle) (spot-goal ?obstacle ?g)) (achieved ?g)))))
