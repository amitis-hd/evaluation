; 1860: feeding a giraffe at head height without a ladder.
(define (extension giraffe-1860)
  (:predicates (feeder-pole ?p - physobj) (feeder ?b - physobj) (fodder ?v - physobj) (feed-goal ?g - goal))
  (:refine useTool
    :effect (forall (?b - physobj ?v - physobj ?g - goal)
              (when (and (feeder-pole ?t) (feeder ?b) (connected ?t ?b) (fodder ?v) (on ?v ?b) (feed-goal ?g)) (achieved ?g)))))
