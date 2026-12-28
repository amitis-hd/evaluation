; 1122: moving water from a bottle to a cup without touching or pouring from the bottle.
(define (extension pipette-1122)
  (:predicates (fits-gap ?i - physobj ?g - physobj) (pipette ?o - physobj) (target-cup ?c - physobj ?g - goal) (no-touch ?o - physobj) (forfeit))
  (:refine pickup
    :effect (when (no-touch ?o) (forfeit)))
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle))
  (:refine press
    :effect (forall (?w - physobj ?b - physobj)
              (when (and (holding ?o) (pipette ?o) (inserted ?o ?b) (inside ?w ?b)) (and (inside ?w ?o) (not (inside ?w ?b))))))
  (:refine pour
    :effect (forall (?w - physobj ?g - goal)
              (when (and (inside ?w ?src) (target-cup ?dst ?g) (not (forfeit))) (achieved ?g)))))
