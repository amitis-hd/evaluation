; 1149: fishing keys out of a narrow drain.
(define (extension keys-1149)
  (:predicates (ties-to ?w - physobj ?o - physobj) (line ?r - physobj) (hook-when-modified ?i - physobj))
  (:refine wrapAround
    :effect (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w))))
  (:refine insertObjectIntoGap
    :precondition (exists (?r - physobj) (and (holding ?r) (line ?r) (connected ?r ?i))))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (and (hook-when-modified ?mech) (in-state ?mech modified))))
  (:refine sweep
    :replace-effect (and)))
