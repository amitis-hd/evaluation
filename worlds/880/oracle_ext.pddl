; 880: a changing screen on the beach without posts.
(define (extension screen-880)
  (:predicates (shelter ?t - physobj ?g - goal))   ; pitched (used), it is a private place to change
  (:refine useTool
    :effect (forall (?g - goal) (when (shelter ?t ?g) (achieved ?g)))))
