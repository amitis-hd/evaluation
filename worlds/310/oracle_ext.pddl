; 310: office chair too low, height lever broken.
(define (extension chair-310)
  (:predicates
    (too-large-for ?a - physobj ?b - physobj)                      ; ?a does not fit on top of ?b
    (raises-seat-of ?top - physobj ?bottom - physobj ?g - goal)    ; a cushion on the seat
    (lifts ?under - physobj ?over - physobj ?g - goal)              ; a stack under the chair
    (rocks-on ?top - physobj ?bottom - physobj))                    ; a rigid stand on a seat rocks
  (:refine putOn
    :precondition (not (too-large-for ?top ?bottom))
    :effect (and (forall (?g - goal) (when (raises-seat-of ?top ?bottom ?g) (achieved ?g)))
                 (forall (?g - goal) (when (lifts ?bottom ?top ?g) (achieved ?g)))       ; the chair resting on the books (putUnder gets this too)
                 (when (rocks-on ?top ?bottom) (has-property ?bottom wobbly))))
  ; the wobble lasts only while the stand stays on the seat
  (:refine pickup
    :effect (forall (?b - physobj)
              (when (and (on ?o ?b) (rocks-on ?o ?b)) (not (has-property ?b wobbly))))))
