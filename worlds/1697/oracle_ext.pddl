; 1697: taking a plant sample from a narrow, gravel-filled crevice.
(define (extension crevice-1697)
  (:predicates (tongs-when-folded ?t - physobj))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (and (tongs-when-folded ?mech) (in-state ?mech folded))))
  (:refine insertObjectIntoGap
    :precondition (or (not (tongs-when-folded ?i)) (in-state ?i folded)))
  (:refine sweep
    :replace-effect (and)))
