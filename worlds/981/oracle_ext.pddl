; 981: packing a guitar safely in a slightly too small bag.
(define (extension guitar-981)
  (:predicates
    (cushions ?w - physobj ?x - physobj)     ; wrapped round ?x, it pads it
    (holds-on ?w - physobj)                  ; wrapped over the padding, it keeps it in place
    (caps ?w - physobj ?x - physobj)         ; pulled over the part that sticks out of the bag
    (pack-goal ?x - physobj ?b - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?c - physobj ?h - physobj ?s - physobj)
              (when (and (cushions ?c ?top) (wrapped-around ?c ?top) (holds-on ?h) (wrapped-around ?h ?top)
                         (caps ?s ?top) (wrapped-around ?s ?top))
                    (forall (?g - goal) (when (pack-goal ?top ?bottom ?g) (achieved ?g)))))))
