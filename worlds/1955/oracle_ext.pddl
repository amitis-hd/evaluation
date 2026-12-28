; 1955: replacing a snapped shoelace.
(define (extension lace-1955)
  (:predicates (cord-when-twisted ?c - physobj) (lace-goal ?s - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (cord-when-twisted ?i) (in-state ?i twisted) (lace-goal ?obstacle ?g)) (achieved ?g)))))
