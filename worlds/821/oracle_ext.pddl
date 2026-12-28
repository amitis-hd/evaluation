; 821: opening a can of beans without a can opener.
(define (extension can-821)
  (:predicates
    (grinds ?s - physobj ?c - physobj)    ; the can's top rubbed on it wears through the seal
    (rim-worn ?c - physobj)
    (pries ?t - physobj ?c - physobj))    ; worked along the rim, it cuts the lid open
  (:refine dab
    :effect (when (grinds ?s ?o) (rim-worn ?o)))
  (:refine press
    :effect (when (rim-worn ?o) (in-state ?o opened)))
  (:refine poke
    :effect (when (pries ?t ?x) (in-state ?x opened))))
