; 765: opening a corked wine bottle at a picnic, with a shoe.
(define (extension shoe-765)
  (:predicates
    (cushions ?t - physobj)              ; the bottle's base in it, it takes the blows
    (corked ?b - physobj)
    (hard-surface ?x - physobj))
  (:refine poke
    :effect (forall (?b - physobj)
              (when (and (cushions ?t) (inserted ?b ?t) (corked ?b) (hard-surface ?x)) (in-state ?b opened))))
  (:refine pluck
    :precondition (forall (?b - physobj) (not (part-of ?o ?b)))))
