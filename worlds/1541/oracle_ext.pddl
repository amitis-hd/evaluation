; 1541: repairing a snapped tent pole.
(define (extension pole-1541)
  (:predicates (needs-cutting ?o - physobj) (sleeves ?a - physobj ?b - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-cutting ?o)) (exists (?s - physobj) (and (holding ?s) (has-property ?s sharp)))))
  (:refine connectTwoObjects
    :effect (forall (?g - goal) (when (and (sleeves ?a ?b ?g) (in-state ?a modified)) (achieved ?g)))))
