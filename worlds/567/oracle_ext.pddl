; 567: fish food behind a heavy cabinet; the gap is too narrow for skewers.
(define (extension fishfood-567)
  (:predicates (fits-gap ?i - physobj ?g - physobj))   ; thin enough to slide into the gap
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (has-property ?mech sticky)
                      (exists (?s - physobj) (and (connected ?mech ?s) (has-property ?s sticky)))))
  (:refine sweep
    :replace-effect
      (forall (?t - physobj ?x - physobj ?g - physobj)
        (when (and (inserted ?t ?g) (in-gap ?x ?g)
                   (or (has-property ?t sticky) (exists (?s - physobj) (and (connected ?t ?s) (has-property ?s sticky))))
                   (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
              (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
