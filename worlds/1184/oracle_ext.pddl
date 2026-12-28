; 1184: a stuck zipper, no lubricant.
(define (extension zip-1184)
  (:predicates (graphite ?o - physobj) (lubed ?z - physobj) (zip-goal ?z - physobj ?g - goal))
  (:refine dab
    :effect (when (graphite ?o) (lubed ?s)))
  (:refine press
    :effect (forall (?g - goal) (when (and (lubed ?o) (zip-goal ?o ?g)) (achieved ?g)))))
