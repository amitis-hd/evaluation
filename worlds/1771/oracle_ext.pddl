; 1771: face painting without brushes.
(define (extension face-1771)
  (:predicates (applicator ?a - physobj) (paint-of ?p - physobj) (loaded ?a - physobj) (face-goal ?f - physobj ?g - goal))
  (:refine dab
    :effect (and (when (and (applicator ?o) (paint-of ?s)) (loaded ?o))
                 (forall (?g - goal) (when (and (loaded ?o) (face-goal ?s ?g)) (achieved ?g))))))
