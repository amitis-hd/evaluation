; 1237: securing a suitcase with a broken lock.
(define (extension case-1237)
  (:predicates (binds-pulls ?w - physobj ?p - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (binds-pulls ?w ?o ?g) (achieved ?g)))))
