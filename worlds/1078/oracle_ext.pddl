; 1078: a visible and audible distress signal in a downpour.
(define (extension signal-1078)
  (:predicates (glows-when-cracked ?o - physobj ?g - goal) (loud ?t - physobj ?g - goal))
  (:refine wiggleHand
    :effect (forall (?o - physobj ?g - goal)
              (when (and (holding ?o) (glows-when-cracked ?o ?g) (in-state ?o twisted)) (achieved ?g))))
  (:refine useTool
    :effect (forall (?g - goal) (when (loud ?t ?g) (achieved ?g)))))
