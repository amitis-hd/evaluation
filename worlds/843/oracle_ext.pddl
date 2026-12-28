; 843: a wobbly library desk.
(define (extension desk-843)
  (:predicates
    (shims-when-folded ?i - physobj ?g - physobj ?d - physobj))   ; folded thick, wedged under the short leg, it levels ?d
  (:refine insertObjectIntoGap
    :effect (forall (?d - physobj) (when (and (shims-when-folded ?i ?obstacle ?d) (in-state ?i folded)) (in-state ?d steadied)))))
