; 1339: styling hair without a brush.
(define (extension hair-1339)
  (:predicates (combs ?t - physobj ?h - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (combs ?o ?s ?g) (achieved ?g)))))
