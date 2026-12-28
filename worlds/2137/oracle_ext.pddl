; 2137: one match in a strong wind.
(define (extension match-2137)
  (:predicates (tinder ?t - physobj) (windbreak ?w - physobj) (striker ?m - physobj) (light-goal ?w - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?p - physobj ?w - physobj ?g - goal)
              (when (and (striker ?t) (tinder ?p) (windbreak ?w) (on ?p ?w) (actor-at ?w) (light-goal ?w ?g)) (achieved ?g)))))
