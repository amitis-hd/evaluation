; 715: a laptop stand to level an uneven table.
(define (extension stand-715)
  (:predicates
    (stand-top ?s - physobj)       ; flat and rigid enough to rest a laptop on
    (sturdy-base ?b - physobj)     ; takes the laptop's weight
    (levelled ?l - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?b - physobj ?g - goal)
              (when (and (levelled ?top ?g) (stand-top ?bottom) (on ?bottom ?b) (sturdy-base ?b)) (achieved ?g)))))
