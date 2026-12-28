; 1632: a continuous room scent without a diffuser.
(define (extension scent-1632)
  (:predicates (scent ?s - physobj) (sachet ?b - physobj) (scented ?b - physobj) (air-goal ?g - goal))
  (:refine pour
    :effect (when (and (scent ?src) (sachet ?dst)) (scented ?dst)))
  (:refine putdown
    :effect (forall (?g - goal) (when (and (scented ?o) (air-goal ?g)) (achieved ?g)))))
