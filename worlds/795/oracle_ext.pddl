; 795: cleaning the deep end of the pool floor without the vacuum.
(define (extension pool-795)
  (:predicates
    (long-enough ?i - physobj ?gap - physobj)
    (long-enough-when-modified ?i - physobj ?gap - physobj)   ; only once extended
    (catches ?t - physobj))                                   ; swept along the floor, it lifts the debris out
  (:refine insertObjectIntoGap
    :precondition (or (long-enough ?i ?obstacle) (and (in-state ?i modified) (long-enough-when-modified ?i ?obstacle))))
  (:refine sweep
    :replace-effect
      (forall (?t - physobj ?x - physobj ?g - physobj)
        (when (and (inserted ?t ?g) (in-gap ?x ?g) (holding ?t) (catches ?t))
              (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
