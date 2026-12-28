; 654: a gold ring down a narrow, deep gap between floorboards.
(define (extension ring-654)
  (:predicates
    (fits-gap ?i - physobj ?g - physobj)
    (sticky-when-chewed ?s - physobj))
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (exists (?s - physobj) (and (connected ?mech ?s) (sticky-when-chewed ?s) (in-state ?s modified)))))
  (:refine sweep
    :replace-effect
      (forall (?t - physobj ?x - physobj ?g - physobj)
        (when (and (inserted ?t ?g) (in-gap ?x ?g) (holding ?t)
                   (exists (?s - physobj) (and (connected ?t ?s) (sticky-when-chewed ?s) (in-state ?s modified))))
              (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
