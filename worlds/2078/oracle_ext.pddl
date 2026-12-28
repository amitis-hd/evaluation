; 2078: carrying trash home with the bins full.
(define (extension trash-2078)
  (:predicates (loose-trash ?t - physobj) (bundler ?b - physobj) (bundled ?t - physobj))
  (:refine wrapAround
    :effect (when (and (bundler ?w) (loose-trash ?o)) (bundled ?o)))
  (:refine pickup
    :precondition (or (not (loose-trash ?o)) (bundled ?o))))
