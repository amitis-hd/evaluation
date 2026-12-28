; 1853: marking off a seed bed on muddy ground.
(define (extension border-1853)
  (:predicates (outline ?l - physobj) (weight ?w - physobj) (seeds ?s - physobj) (laid ?x - physobj) (border-site ?x - physobj ?g - goal))
  (:refine moveTo
    :effect (forall (?p - physobj) (when (and (= ?p ?e) (seeds ?p)) (in-state ?p broken))))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?obstacle soft)))
  (:refine putdown
    :effect (forall (?x - physobj ?g - goal)
              (when (and (actor-at ?x) (border-site ?x ?g))
                    (and (when (outline ?o) (laid ?x)) (when (and (weight ?o) (laid ?x)) (achieved ?g)))))))
