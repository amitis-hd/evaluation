; 2005: a ring behind a heavy cabinet among cables.
(define (extension ring-2005)
  (:predicates (gluable ?s - physobj) (tacky ?s - physobj))
  (:refine dab
    :effect (when (and (has-property ?o sticky) (gluable ?s)) (tacky ?s)))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g))) (tacky ?mech)))
  (:refine sweep
    :replace-effect (and)))
