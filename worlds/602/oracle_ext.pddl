; 602: a flush drawer with its handle broken off.
(define (extension drawer-602)
  (:predicates (grips ?t - physobj ?x - physobj)   ; stuck onto ?x, ?t holds fast enough to pull it
               (flush ?x - physobj))                ; nothing for fingers to get hold of
  (:refine pluck
    :precondition (not (flush ?o)))
  (:refine retractArm
    :effect (forall (?t - physobj ?x - physobj)
              (when (and (holding ?t) (grips ?t ?x) (or (dabbed ?t ?x) (hooked ?t ?x))) (in-state ?x opened)))))
