; 2040: lighting a fire with a cracked magnifier. The sun is out.
(define (extension fire-2040)
  (:predicates (lens ?l - physobj) (tinder ?t - physobj) (fire-goal ?g - goal))
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal)
              (when (and (lens ?t) (tinder ?x) (or (actor-at ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))) (fire-goal ?g)) (achieved ?g)))))
