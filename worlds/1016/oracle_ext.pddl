; 1016: skimming leaves from an above-ground pool.
(define (extension skim-1016)
  (:predicates (tow-line ?r - physobj) (catches ?t - physobj))
  (:refine insertObjectIntoGap
    :precondition (exists (?r - physobj) (and (holding ?r) (tow-line ?r) (connected ?r ?i))))
  (:refine sweep
    :replace-effect
      (forall (?t - physobj ?x - physobj ?g - physobj)
        (when (and (inserted ?t ?g) (in-gap ?x ?g) (catches ?t)
                   (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
              (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
