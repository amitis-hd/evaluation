; 1833: clearing light, sticky snow from a swing.
(define (extension swing-1833)
  (:predicates (clears ?t - physobj) (clear-goal ?s - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (and (clears ?o) (clear-goal ?s ?g)) (achieved ?g)))))
