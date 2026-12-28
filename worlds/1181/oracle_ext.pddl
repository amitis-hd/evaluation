; 1181: a loose door handle with no screws.
(define (extension handle-1181)
  (:predicates (shims ?w - physobj) (fits ?i - physobj ?s - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?w - physobj ?g - goal)
              (when (and (shims ?w) (or (wrapped-around ?w ?obstacle) (dabbed ?w ?obstacle)) (fits ?i ?obstacle ?g)) (achieved ?g)))))
