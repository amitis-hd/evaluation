; 1041: carving an RC-car track in the snow.
(define (extension track-1041)
  (:predicates (carves ?t - physobj ?x - physobj ?g - goal))
  (:refine pickup
    :precondition (not (has-property ?o hot)))
  (:refine dab
    :effect (forall (?g - goal) (when (carves ?o ?s ?g) (achieved ?g)))))
