; 1631: hanging a heavy picture without a hammer.
(define (extension nail-1631)
  (:predicates (striker ?o - physobj) (driven ?n - physobj) (hang-goal ?n - physobj ?g - goal))
  (:refine dab
    :effect (and (forall (?g - goal) (when (and (striker ?o) (hang-goal ?s ?g)) (driven ?s)))
                 (when (or (has-property ?o fragile) (has-property ?o weak)) (in-state ?o broken))))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (driven ?bottom) (hang-goal ?bottom ?g) (has-property ?top heavy)) (achieved ?g)))))
