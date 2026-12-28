; 1415: flipping burgers without tongs.
(define (extension flip-1415)
  (:predicates (flips-when-folded ?t - physobj ?x - physobj ?g - goal))
  (:refine pickup
    :precondition (not (has-property ?o hot)))
  (:refine modifyForm
    :precondition (not (has-property ?o rigid)))
  (:refine dab
    :effect (and (forall (?g - goal) (when (and (flips-when-folded ?o ?s ?g) (in-state ?o folded)) (achieved ?g)))
                 (when (and (has-property ?o weak) (has-property ?s hot)) (in-state ?o broken)))))
