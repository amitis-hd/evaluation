; 444: lifting delicate fried eggs out of the pan without a spatula.
(define (extension eggs-444)
  (:predicates (lifts ?t - physobj ?o - physobj))   ; slid under ?o, ?t lifts it whole
  (:refine pickup
    :precondition (or (not (has-property ?o fragile))
                      (exists (?t - physobj) (and (holding ?t) (lifts ?t ?o)))))
  (:refine poke
    :effect (when (has-property ?x fragile) (in-state ?x broken))))
