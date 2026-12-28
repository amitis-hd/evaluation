; 991: lubricating a squeaky garage door with frozen butter.
(define (extension squeak-991)
  (:predicates
    (lubricant ?b - physobj)               ; once warmed and softened, it greases what it is rubbed on
    (applicator ?r - physobj)
    (loaded ?r - physobj)
    (grease-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (and (when (and (lubricant ?o) (in-state ?o pressed) (applicator ?s)) (loaded ?s))
                 (forall (?g - goal)
                   (when (and (grease-goal ?s ?g) (or (and (lubricant ?o) (in-state ?o pressed)) (and (applicator ?o) (loaded ?o))))
                         (achieved ?g))))))
