; 1604: straightening a picture on a high wall with no ladder.
(define (extension pic-1604)
  (:predicates (wedge ?w - physobj) (nudge-goal ?x - physobj ?g - goal))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine insertObjectIntoGap
    :effect (when (wedge ?i) (in-state ?obstacle steadied)))
  (:refine dab
    :effect (forall (?g - goal) (when (and (elevated) (has-property ?o short) (nudge-goal ?s ?g)) (achieved ?g)))))
