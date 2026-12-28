; 1010: collecting rainwater without buckets.
(define (extension rain-1010)
  (:predicates
    (in-the-open ?e - entity)
    (catches-rain ?c - physobj ?g - goal))   ; set out in the rain, it collects plenty of water
  (:refine putdown
    :effect (forall (?e - entity ?g - goal)
              (when (and (actor-at ?e) (in-the-open ?e) (catches-rain ?o ?g)) (achieved ?g)))))
