; 1904: scooping rock-hard ice cream.
(define (extension ice-1904)
  (:predicates (hot-water ?t - physobj) (scoop ?s - physobj) (warm ?s - physobj) (serve-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (and (when (and (scoop ?o) (hot-water ?s)) (warm ?o))
                 (when (and (has-property ?o weak) (hot-water ?s)) (in-state ?o broken))
                 (forall (?g - goal) (when (and (warm ?o) (serve-goal ?s ?g)) (achieved ?g))))))
