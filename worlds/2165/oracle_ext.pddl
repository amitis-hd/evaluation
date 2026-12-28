; 2165: a heart of palm in a dense, tall stem, no blade.
(define (extension palm-2165)
  (:refine pluck
    :precondition (forall (?w - physobj) (not (and (part-of ?o ?w) (has-property ?w rigid)))))
  (:refine takeApartObject
    :precondition (not (has-property ?o rigid)))
  (:refine sweep
    :replace-effect (and)))
