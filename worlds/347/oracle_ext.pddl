; 347: a screw rolled under a heavy desk.
(define (extension screw-347)
  (:predicates
    (long-enough ?i - physobj ?gap - physobj)                ; reaches far enough into this gap
    (long-enough-when-modified ?i - physobj ?gap - physobj)) ; only once reshaped (modifyForm)
  (:refine insertObjectIntoGap
    :precondition (or (long-enough ?i ?obstacle)
                      (and (in-state ?i modified) (long-enough-when-modified ?i ?obstacle)))))
