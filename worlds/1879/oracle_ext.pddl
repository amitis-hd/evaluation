; 1879: a pen cap between a bookshelf and the wall.
(define (extension cap-1879)
  (:predicates (spears ?s - physobj))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g))) (spears ?mech)))
  (:refine sweep
    :replace-effect (and)))
