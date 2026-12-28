; 1155: preparing hard vegetables with a blunt knife.
(define (extension veg-1155)
  (:predicates (cuts-up ?o - physobj ?s - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (cuts-up ?o ?s ?g) (achieved ?g)))))
