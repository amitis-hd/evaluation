; 359: a cat on the top shelf of a high bookcase.
(define (extension cat-359)
  (:predicates (hurt-if-dropped ?x - physobj))       ; knocked down onto a bare floor, it is hurt
  ; knocking something off a shelf drops it: hurt unless something soft lies where it lands
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (has-property ?t long)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (high ?x)) (not (out-of-reach ?x)))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (has-property ?t long) (hurt-if-dropped ?x)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t))))
                        (not (exists (?c - physobj ?e - entity)
                               (and (has-property ?c soft) (placed-at ?x ?e) (placed-at ?c ?e)))))
                   (in-state ?x broken)))))
  ; pulling it down with a hooked stick drops it the same way
  (:refine retractArm
    :effect (forall (?t - physobj ?x - physobj)
              (when (and (hooked ?t ?x) (high ?x) (hurt-if-dropped ?x)
                         (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t))))
                         (not (exists (?c - physobj ?e - entity)
                                (and (has-property ?c soft) (placed-at ?x ?e) (placed-at ?c ?e)))))
                    (in-state ?x broken)))))
