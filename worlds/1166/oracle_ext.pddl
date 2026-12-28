; 1166: a loose table leg, no wood glue.
(define (extension leg-1166)
  (:predicates (packs ?w - physobj) (fits-socket ?i - physobj ?s - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?w - physobj ?g - goal)
              (when (and (packs ?w) (wrapped-around ?w ?i) (fits-socket ?i ?obstacle ?g)) (achieved ?g)))))
