; 2072: a car stuck in mud.
(define (extension mud-2072)
  (:predicates (traction-mat ?m - physobj) (traction ?t - physobj) (drive-goal ?c - physobj ?t - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (and (when (traction-mat ?i) (traction ?obstacle))
                 (when (has-property ?i weak) (in-state ?i broken))))
  (:refine press
    :effect (forall (?t - physobj ?g - goal) (when (and (drive-goal ?o ?t ?g) (traction ?t)) (achieved ?g)))))
