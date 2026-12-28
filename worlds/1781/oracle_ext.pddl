; 1781: frying an egg in sunlight without a pan.
(define (extension solar-1781)
  (:predicates (lens ?l - physobj) (pan ?p - physobj) (egg-of ?e - physobj) (fry-goal ?g - goal))
  (:refine useTool
    :effect (forall (?p - physobj ?x - physobj ?g - goal)
              (when (and (lens ?t) (pan ?p) (egg-of ?x) (on ?x ?p) (fry-goal ?g)) (achieved ?g)))))
