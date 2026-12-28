; 1932: a stopper inside a narrow test tube.
(define (extension stopper-1932)
  (:predicates (hook-when-modified ?h - physobj))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (and (hook-when-modified ?mech) (in-state ?mech modified))))
  (:refine sweep
    :replace-effect (and)))
