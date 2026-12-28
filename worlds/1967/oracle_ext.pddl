; 1967: chilling champagne fast with no room in the freezer.
(define (extension champ-1967)
  (:predicates (chill ?i - physobj) (salt ?s - physobj) (chill-bag ?b - physobj) (iced ?b - physobj) (salted ?b - physobj) (cool-goal ?c - physobj ?g - goal))
  (:refine putOn
    :effect (when (and (chill ?top) (chill-bag ?bottom)) (iced ?bottom)))
  (:refine pour
    :effect (when (and (salt ?src) (chill-bag ?dst)) (salted ?dst)))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (iced ?w) (salted ?w) (cool-goal ?o ?g)) (achieved ?g)))))
