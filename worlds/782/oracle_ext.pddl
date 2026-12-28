; 782: a kite tangled in a thorny bush; it cannot be freed without tearing it.
(define (extension kite-782)
  (:predicates (tangled-in ?x - physobj ?b - physobj))
  (:refine pluck
    :effect (forall (?b - physobj) (when (tangled-in ?o ?b) (in-state ?o broken))))
  (:refine takeApartObject
    :precondition (forall (?x - physobj) (not (tangled-in ?x ?o)))))
