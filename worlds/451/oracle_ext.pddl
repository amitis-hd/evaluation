; 451: a hot baking sheet in the oven, no mitts or tongs.
(define (extension cookies-451)
  (:predicates
    (lifts-hot ?t - physobj ?o - physobj)              ; held in the hand, ?t protects it from the hot ?o
    (lifts-hot-when-folded ?t - physobj ?o - physobj)) ; only folded thick
  (:refine pickup
    :precondition (or (not (has-property ?o hot))
                      (exists (?t - physobj)
                        (and (holding ?t) (or (lifts-hot ?t ?o) (and (in-state ?t folded) (lifts-hot-when-folded ?t ?o))))))))
