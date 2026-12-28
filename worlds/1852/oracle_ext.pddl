; 1852: transplanting a flower into hard ground with no trowel.
(define (extension trans-1852)
  (:predicates (loosens ?t - physobj) (scoops ?t - physobj) (loose ?s - physobj) (holed ?s - physobj) (plant-goal ?s - physobj ?g - goal))
  (:refine poke
    :effect (when (loosens ?t) (loose ?x)))
  (:refine dab
    :effect (when (and (scoops ?o) (loose ?s)) (holed ?s)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (holed ?bottom) (plant-goal ?bottom ?g)) (achieved ?g)))))
