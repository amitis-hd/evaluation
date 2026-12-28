; 872: chilling drinks without enough ice.
(define (extension chill-872)
  (:predicates
    (chills ?c - physobj ?x - physobj)        ; set on ?x, it cools it
    (insulates ?w - physobj)
    (chill-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?c - physobj ?g - goal)
              (when (and (insulates ?w) (chills ?c ?o) (on ?c ?o) (chill-goal ?o ?g)) (achieved ?g)))))
