; 1587: planting small bulbs in hard soil.
(define (extension bulbs-1587)
  (:predicates (dibber ?t - physobj) (holed ?s - physobj) (plant-goal ?s - physobj ?g - goal))
  (:refine poke
    :effect (when (dibber ?t) (holed ?x)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (holed ?bottom) (plant-goal ?bottom ?g) (has-property ?top small)) (achieved ?g)))))
