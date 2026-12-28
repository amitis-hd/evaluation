; 1156: starting a fire with no matches on a cloudy day.
(define (extension fire-1156)
  (:predicates (spindle ?o - physobj) (catches-ember ?c - physobj) (fire-board ?b - physobj ?g - goal))
  (:refine twist
    :effect (forall (?c - physobj ?b - physobj ?g - goal)
              (when (and (spindle ?o) (catches-ember ?c) (on ?c ?b) (fire-board ?b ?g)) (achieved ?g)))))
