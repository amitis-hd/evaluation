; 708: a poster to hang too high to reach, even from the table with the broomstick.
(define (extension poster-708)
  (:predicates
    (combined-reaches ?a - physobj ?b - physobj)   ; joined end to end, they make a long enough pole
    (long-pole ?y - physobj)
    (hangs ?p - physobj ?x - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (when (or (combined-reaches ?a ?b) (combined-reaches ?b ?a)) (and (long-pole ?a) (long-pole ?b))))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine sweep
    :effect (forall (?x - physobj ?p - physobj ?g - goal)
              (when (and (hangs ?p ?x ?g) (actor-at ?x) (elevated)
                         (exists (?y - physobj ?z - physobj)
                           (and (holding ?y) (long-pole ?y)
                                (or (connected ?y ?p) (and (connected ?y ?z) (connected ?z ?p))))))
                    (achieved ?g)))))
