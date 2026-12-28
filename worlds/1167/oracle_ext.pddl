; 1167: a broken sunglasses hinge, no glue.
(define (extension hinge-1167)
  (:predicates (pin-when-modified ?i - physobj ?h - physobj ?g - goal) (ties-hinge ?w - physobj ?h - physobj ?g - goal) (melts ?t - physobj ?x - physobj))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (pin-when-modified ?i ?obstacle ?g) (in-state ?i modified)) (achieved ?g))))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (ties-hinge ?w ?o ?g) (achieved ?g))))
  (:refine useTool
    :effect (forall (?x - physobj) (when (melts ?t ?x) (in-state ?x broken)))))
