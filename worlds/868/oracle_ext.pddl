; 868: a plastic object stuck deep in the garage-door track.
(define (extension track-868)
  (:predicates
    (long-enough ?i - physobj ?gap - physobj)
    (long-enough-when-modified ?i - physobj ?gap - physobj)
    (hooks-when-modified ?i - physobj))     ; bent into a hook, it can pull out what is stuck
  (:refine insertObjectIntoGap
    :precondition (or (long-enough ?i ?obstacle) (and (in-state ?i modified) (long-enough-when-modified ?i ?obstacle))))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (and (hooks-when-modified ?mech) (in-state ?mech modified))))
  (:refine sweep
    :replace-effect (and)))
