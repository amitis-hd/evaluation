; 2047: freeing a key stuck in an old lock.
(define (extension key-2047)
  (:predicates (lubricant ?l - physobj) (stuck ?k - physobj) (lubed ?k - physobj))
  (:refine dab
    :effect (when (lubricant ?o) (lubed ?s)))
  (:refine pluck
    :precondition (or (not (stuck ?o)) (lubed ?o)))
  (:refine takeApartObject
    :precondition (forall (?p - physobj) (not (and (part-of ?p ?o) (stuck ?p))))))
