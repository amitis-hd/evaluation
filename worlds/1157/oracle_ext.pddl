; 1157: a birdhouse without nails, screws or good tape.
(define (extension bird-1157)
  (:predicates (needs-cutting ?o - physobj) (hangs-house ?w - physobj ?o - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-cutting ?o)) (exists (?s - physobj) (and (holding ?s) (has-property ?s sharp)))))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (hangs-house ?w ?o ?g) (in-state ?o modified)) (achieved ?g)))))
