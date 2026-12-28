; 506: a musty apartment.
(define (extension musty-506)
  (:predicates
    (absorbs-odour ?x - physobj)                      ; draws the musty smell out of the air
    (scents ?o - physobj ?s - physobj ?g - goal))     ; dabbed onto ?s, ?o scents the room if ?s also absorbs odour
  (:refine dab
    :effect (forall (?g - goal ?x - physobj)
              (when (and (scents ?o ?s ?g) (inside ?x ?s) (absorbs-odour ?x)) (achieved ?g)))))
