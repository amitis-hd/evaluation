; 1164: a loose fence board, no nails.
(define (extension fence-1164)
  (:predicates (binds-fence ?w - physobj ?o - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (binds-fence ?w ?o ?g) (achieved ?g)))))
