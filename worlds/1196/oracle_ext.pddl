; 1196: a heavy roller shutter jammed in its roller box, out of reach.
(define (extension shutter-1196)
  (:predicates (fix-target ?o - physobj ?g - goal))
  (:refine sweep
    :replace-effect (forall (?t - physobj) (when (and (holding ?t) (has-property ?t weak)) (in-state ?t broken))))
  (:refine press
    :effect (forall (?g - goal) (when (and (fix-target ?o ?g) (elevated) (not (out-of-reach ?o))) (achieved ?g)))))
