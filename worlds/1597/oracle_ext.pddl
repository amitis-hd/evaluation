; 1597: punching filing holes without a hole punch.
(define (extension holes-1597)
  (:predicates (punch ?p - physobj) (striker ?h - physobj) (hole-goal ?x - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?p - physobj ?x - physobj ?g - goal)
              (when (and (striker ?t) (punch ?p) (holding ?p) (poked ?p ?x) (hole-goal ?x ?g)) (achieved ?g)))))
