; 1896: sowing a straight row without a ruler.
(define (extension row-1896)
  (:predicates (guide-when-twisted ?g - physobj) (guided ?s - physobj) (row-goal ?s - physobj ?g - goal))
  (:refine putOn
    :effect (and (when (and (guide-when-twisted ?top) (in-state ?top twisted)) (guided ?bottom))
                 (forall (?g - goal) (when (and (guided ?bottom) (row-goal ?bottom ?g) (has-property ?top small)) (achieved ?g))))))
