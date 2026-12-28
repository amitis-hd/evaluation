; 1027: plugging a leak in a boat.
(define (extension boat-1027)
  (:predicates (plugs-when-folded ?i - physobj ?h - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (plugs-when-folded ?i ?obstacle ?g) (in-state ?i folded)) (achieved ?g)))))
