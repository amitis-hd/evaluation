; 1004: sun protection without a hat.
(define (extension sun-1004)
  (:predicates (shades ?o - physobj ?h - physobj ?g - goal))   ; worn on ?h, it shades the head and face
  (:refine putOn
    :effect (forall (?g - goal) (when (shades ?top ?bottom ?g) (achieved ?g)))))
