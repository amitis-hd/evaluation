; 407: a stubborn shirt wrinkle, no iron.
(define (extension shirt-407)
  (:predicates (flattens ?top - physobj ?bottom - physobj ?g - goal))   ; pressed down on ?bottom, it presses the wrinkle out
  (:refine putOn
    :effect (forall (?g - goal) (when (flattens ?top ?bottom ?g) (achieved ?g)))))
