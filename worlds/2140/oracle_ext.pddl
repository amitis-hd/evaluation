; 2140: scaring animals away while hidden, with injured hands.
(define (extension noise-2140)
  (:predicates (ringer ?b - physobj) (cover-site ?h - physobj ?g - goal))
  (:refine throw
    :effect (and))
  (:refine press
    :effect (forall (?h - physobj ?g - goal) (when (and (ringer ?o) (holding ?o) (actor-at ?h) (cover-site ?h ?g)) (achieved ?g)))))
