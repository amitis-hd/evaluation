; 478: a makeshift camping pillow.
(define (extension pillow-478)
  (:predicates (stuffs ?top - physobj ?bag - physobj ?g - goal))   ; put in ?bag, it makes a soft, firm pillow
  (:refine putOn
    :effect (forall (?g - goal) (when (stuffs ?top ?bottom ?g) (achieved ?g)))))
