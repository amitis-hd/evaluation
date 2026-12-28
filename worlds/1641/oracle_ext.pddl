; 1641: freeing a car stuck in snow.
(define (extension snow-1641)
  (:predicates (traction-mat ?m - physobj) (grit ?g - physobj) (traction ?t - physobj) (drive-goal ?c - physobj ?t - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (and (traction-mat ?i) (dug-at ?obstacle)) (traction ?obstacle)))
  (:refine pour
    :effect (when (and (grit ?src) (in-state ?src pressed) (dug-at ?dst)) (traction ?dst)))
  (:refine press
    :effect (forall (?t - physobj ?g - goal) (when (and (drive-goal ?o ?t ?g) (traction ?t)) (achieved ?g)))))
