; 1152: cooling soup without a fan or changing its taste.
(define (extension soup-1152)
  (:predicates (fans ?o - physobj ?x - physobj ?g - goal) (stirs-cool ?t - physobj ?x - physobj ?g - goal) (changes-taste ?o - physobj ?x - physobj))
  (:refine wiggleHand
    :effect (forall (?o - physobj ?x - physobj ?g - goal) (when (and (holding ?o) (fans ?o ?x ?g)) (achieved ?g))))
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal) (when (stirs-cool ?t ?x ?g) (achieved ?g))))
  (:refine putOn
    :effect (when (changes-taste ?top ?bottom) (in-state ?bottom modified))))
