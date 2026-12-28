; 603: hiding valuables from a curious toddler.
(define (extension hide-603)
  (:predicates
    (disguises ?c - physobj ?place - physobj ?g - goal)   ; ?c set on ?place passes unnoticed
    (conceals ?c - physobj ?place - physobj ?g - goal))   ; ?c fastened to ?place is out of sight
  (:refine putOn
    :effect (forall (?v - physobj ?g - goal)
              (when (and (disguises ?top ?bottom ?g) (on ?v ?top) (has-property ?v precious)) (achieved ?g))))
  (:refine connectTwoObjects
    :effect (forall (?v - physobj ?g - goal)
              (when (and (conceals ?a ?b ?g) (on ?v ?a) (has-property ?v precious)) (achieved ?g)))))
