; 2125: a stuck jar lid.
(define (extension jar-2125)
  (:predicates (lever ?l - physobj) (unsealed ?j - physobj) (open-goal ?j - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (lever ?i) (unsealed ?obstacle)))
  (:refine twist
    :effect (forall (?g - goal) (when (and (unsealed ?o) (open-goal ?o ?g)) (achieved ?g)))))
