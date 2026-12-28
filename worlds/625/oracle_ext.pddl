; 625: a corked wine bottle, no corkscrew.
(define (extension wine-625)
  (:predicates
    (pushes-in ?t - physobj ?c - physobj)   ; pressed hard against ?c, it pushes it down into the bottle
    (cork-of ?c - physobj ?b - physobj))
  (:refine pluck
    :precondition (forall (?b - physobj) (not (cork-of ?o ?b))))   ; jammed in tight: fingers cannot pull it
  (:refine poke
    :effect (forall (?b - physobj) (when (and (pushes-in ?t ?x) (cork-of ?x ?b)) (in-state ?b opened)))))
