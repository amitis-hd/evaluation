; 659: a squeaky floorboard that cannot be lifted.
(define (extension squeak-659)
  (:predicates
    (lubricates ?src - physobj ?f - physobj ?g - goal)   ; poured over the seams of ?f and worked in, it stops the rubbing
    (shims ?i - physobj ?f - physobj ?g - goal))         ; wedged into the seam, it stops the board moving
  (:refine pour
    :effect (forall (?g - goal) (when (lubricates ?src ?dst ?g) (achieved ?g))))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (shims ?i ?obstacle ?g) (achieved ?g)))))
