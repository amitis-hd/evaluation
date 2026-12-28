; 368: a dog bowl rolled under a heavy, wedged wardrobe.
(define (extension bowl-368)
  (:predicates
    (long-enough ?i - physobj ?gap - physobj)
    (combined-reaches ?a - physobj ?b - physobj ?gap - physobj))   ; joined together, the two reach
  (:refine insertObjectIntoGap
    :precondition (long-enough ?i ?obstacle))
  (:refine connectTwoObjects
    :effect (forall (?gap - physobj)
              (when (combined-reaches ?a ?b ?gap) (and (long-enough ?a ?gap) (long-enough ?b ?gap))))))
