; 442: draining pasta without a strainer.
(define (extension pasta-442)
  (:predicates
    (lifts-hot ?t - physobj ?o - physobj)             ; with ?t in hand, the hot ?o can be picked up
    (drained-onto ?o - physobj ?b - physobj ?g - goal))
  (:refine pickup
    :precondition (or (not (has-property ?o hot))
                      (exists (?t - physobj) (and (holding ?t) (lifts-hot ?t ?o)))))
  (:refine putOn
    :effect (forall (?g - goal) (when (drained-onto ?top ?bottom ?g) (achieved ?g)))))
