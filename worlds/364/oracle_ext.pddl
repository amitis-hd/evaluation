; 364: a dog toy stuck on the roof.
(define (extension toy-364)
  (:predicates (long-enough ?t - physobj ?x - physobj))   ; reaches up to ?x
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (long-enough ?t ?x)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (high ?x)) (not (out-of-reach ?x))))))))
