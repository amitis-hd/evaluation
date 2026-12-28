; 1083: hanging a curtain where the tension rod is too short.
(define (extension curtain-1083)
  (:predicates (mounts ?o - physobj ?w - physobj) (mounted ?o - physobj) (rail ?w - physobj ?g - goal))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine dab
    :effect (when (and (mounts ?o ?s) (elevated))
                  (and (mounted ?o) (placed-at ?o ?s) (not (holding ?o))
                       (forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h)))))))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (rail ?w ?g) (mounted ?o)) (achieved ?g)))))
