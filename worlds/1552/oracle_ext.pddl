; 1552: lubricating jammed steering with a headless aerosol.
(define (extension steer-1552)
  (:predicates (valve ?c - physobj) (applicator ?a - physobj) (lubed ?a - physobj) (lube-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (and (when (and (valve ?o) (applicator ?s)) (lubed ?s))
                 (forall (?g - goal) (when (and (lubed ?o) (lube-goal ?s ?g)) (achieved ?g))))))
