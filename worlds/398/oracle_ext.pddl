; 398: a tiny spider in a high ceiling corner, to be removed unhurt.
(define (extension spider-398)
  (:predicates
    (catches ?t - physobj ?x - physobj ?g - goal)   ; held up to ?x, this soft thing catches it unhurt
    (reaches-up ?y - physobj)                       ; long enough to hold something up to the ceiling
    (crushes ?t - physobj ?x - physobj))            ; hitting ?x with it hurts ?x
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))
           (forall (?t - physobj ?x - physobj ?g - goal)
             (when (and (high ?x) (actor-at ?x) (catches ?t ?x ?g)
                        (exists (?y - physobj) (and (holding ?y) (reaches-up ?y) (connected ?y ?t))))
                   (and (achieved ?g) (not (high ?x)))))
           (forall (?t - physobj ?x - physobj)
             (when (and (high ?x) (actor-at ?x) (holding ?t) (reaches-up ?t) (crushes ?t ?x)
                        (forall (?c - physobj) (not (connected ?t ?c))))
                   (in-state ?x broken)))))
  (:refine throw
    :effect (forall (?o - physobj ?x - physobj)
              (when (and (holding ?o) (actor-at ?x) (crushes ?o ?x)) (in-state ?x broken)))))
