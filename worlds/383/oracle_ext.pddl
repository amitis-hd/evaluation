; 383: a phone under a large bookshelf.
(define (extension phone-383)
  (:predicates
    (long-enough ?i - physobj ?gap - physobj)                ; reaches far enough into this gap
    (long-enough-when-modified ?i - physobj ?gap - physobj)) ; only once reshaped (modifyForm)
  (:refine insertObjectIntoGap
    :precondition (or (long-enough ?i ?obstacle)
                      (and (in-state ?i modified) (long-enough-when-modified ?i ?obstacle)))))
