; 1274: a makeshift basketball hoop.
(define (extension hoop-1274)
  (:predicates (fastens ?w - physobj) (hoop-candidate ?o - physobj) (mount-site ?x - physobj ?g - goal))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine wrapAround
    :effect (forall (?x - physobj ?g - goal)
              (when (and (elevated) (actor-at ?x) (mount-site ?x ?g) (fastens ?w) (hoop-candidate ?o)) (achieved ?g)))))
