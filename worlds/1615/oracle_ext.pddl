; 1615: fishing a slimy item out of a narrow vent.
(define (extension vent-1615)
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i short)))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g))) (has-property ?mech hook-shaped)))
  (:refine sweep
    :replace-effect (and)))
