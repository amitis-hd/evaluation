; 1633: tightening a deep-set hinge screw without a screwdriver.
(define (extension hinge-1633)
  (:predicates (needs-flattening ?o - physobj) (fits-gap ?i - physobj ?g - physobj) (slot-goal ?s - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-flattening ?o)) (exists (?h - physobj) (and (holding ?h) (has-property ?h heavy)))))
  (:refine insertObjectIntoGap
    :precondition (and (fits-gap ?i ?obstacle) (or (not (needs-flattening ?i)) (in-state ?i modified))))
  (:refine twist
    :effect (forall (?s - physobj ?g - goal)
              (when (and (inserted ?o ?s) (in-state ?o modified) (slot-goal ?s ?g)) (achieved ?g)))))
