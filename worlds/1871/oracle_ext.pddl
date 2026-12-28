; 1871: a ring behind a heavy couch.
(define (extension ring-1871)
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g))) (has-property ?mech hook-shaped)))
  (:refine sweep
    :replace-effect (and)))
