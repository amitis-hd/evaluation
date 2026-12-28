; 1822: taping a torn map in gusty wind.
(define (extension map-1822)
  (:predicates (mends ?t - physobj ?m - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (mends ?w ?o ?g) (in-state ?o pressed)) (achieved ?g)))))
