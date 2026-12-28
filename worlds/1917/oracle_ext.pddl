; 1917: tightening an eyeglass screw without a tiny screwdriver.
(define (extension glasses-1917)
  (:predicates (fits-gap ?i - physobj ?g - physobj) (screw-goal ?s - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle))
  (:refine twist
    :effect (forall (?s - physobj ?g - goal) (when (and (inserted ?o ?s) (screw-goal ?s ?g)) (achieved ?g)))))
