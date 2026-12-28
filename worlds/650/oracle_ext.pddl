; 650: a spider high on an arched ceiling, to be caught alive.
(define (extension spider-650)
  (:predicates
    (catches ?t - physobj ?x - physobj ?g - goal)   ; swept over ?x, this container traps it unhurt
    (reaches-up ?y - physobj)                       ; a pole that, from the ladder, reaches the ceiling
    (crushes ?t - physobj ?x - physobj))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
           (forall (?t - physobj ?x - physobj ?g - goal)
             (when (and (high ?x) (actor-at ?x) (elevated) (catches ?t ?x ?g)
                        (exists (?y - physobj) (and (holding ?y) (reaches-up ?y) (connected ?y ?t))))
                   (and (achieved ?g) (not (high ?x)))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (elevated) (holding ?t) (crushes ?t ?x)
                        (forall (?c - physobj) (not (connected ?t ?c))))
                   (in-state ?x broken))))))
