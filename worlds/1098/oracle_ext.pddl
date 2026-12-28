; 1098: emptying a bottle without touching it or pouring.
(define (extension wick-1098)
  (:predicates (fits-gap ?i - physobj ?g - physobj) (wicks-when-twisted ?i - physobj ?b - physobj ?g - goal) (no-touch ?o - physobj) (forfeit))
  (:refine pickup
    :effect (when (no-touch ?o) (forfeit)))
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle)
    :effect (forall (?g - goal) (when (and (wicks-when-twisted ?i ?obstacle ?g) (in-state ?i twisted) (not (forfeit))) (achieved ?g)))))
