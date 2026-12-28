; 402: a phone under the bed, out of reach; nothing reaches it.
(define (extension phone-402)
  (:predicates (long-enough ?i - physobj ?gap - physobj))   ; reaches far enough into this gap (true of nothing here)
  (:refine insertObjectIntoGap
    :precondition (long-enough ?i ?obstacle)))
