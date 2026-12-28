; 446: softening frozen butter without a microwave.
(define (extension butter-446)
  (:predicates (softens-on ?o - physobj ?w - physobj ?g - goal))   ; set on or wrapped in ?w, ?o softens
  (:refine putOn
    :effect (forall (?g - goal) (when (softens-on ?top ?bottom ?g) (achieved ?g))))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (softens-on ?o ?w ?g) (achieved ?g)))))
