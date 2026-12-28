; 876: flip-flops that sink into the sand.
(define (extension sand-876)
  (:predicates
    (widens ?a - physobj ?b - physobj)       ; tied under ?b, ?a spreads the weight
    (wide-soles ?f - physobj)
    (walk-goal ?f - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (and (when (widens ?a ?b) (wide-soles ?b)) (when (widens ?b ?a) (wide-soles ?a))))
  (:refine walk
    :effect (forall (?f - physobj ?g - goal) (when (and (walk-goal ?f ?g) (wide-soles ?f)) (achieved ?g)))))
