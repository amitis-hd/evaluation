; 1949: protecting food from birds.
(define (extension birds-1949)
  (:predicates (sealed-store ?c - physobj) (food ?f - physobj) (guard-goal ?f - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (sealed-store ?obstacle) (food ?i) (guard-goal ?i ?g)) (achieved ?g)))))
