; 1063: deep pots for seedlings.
(define (extension seed-1063)
  (:predicates (deep-pot ?c - physobj ?s - physobj ?g - goal) (pierces ?t - physobj) (drained ?c - physobj))
  (:refine poke
    :effect (when (and (pierces ?t) (has-property ?x container)) (drained ?x)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (deep-pot ?bottom ?top ?g) (drained ?bottom)) (achieved ?g)))))
