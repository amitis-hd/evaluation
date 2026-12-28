; 310: office chair too low, height lever broken.
(define (extension chair-310)
  (:predicates
    (too-large-for ?a - physobj ?b - physobj)
    (raises-seat-of ?top - physobj ?bottom - physobj ?g - goal)
    (rocks-on ?top - physobj ?bottom - physobj)       ; a rigid stand on a seat rocks
    (rolls-off ?top - physobj ?bottom - physobj))     ; a chair on casters rolls off a pile of books
  (:refine putOn
    :precondition (not (too-large-for ?top ?bottom))
    :effect (and (forall (?g - goal) (when (raises-seat-of ?top ?bottom ?g) (achieved ?g)))
                 (when (rocks-on ?top ?bottom) (has-property ?bottom wobbly))
                 (when (rolls-off ?top ?bottom) (has-property ?top wobbly))))
  ; the wobble lasts only while the thing stays on top: taking it off undoes it
  (:refine pickup
    :effect (forall (?b - physobj)
              (and (when (and (on ?o ?b) (rocks-on ?o ?b)) (not (has-property ?b wobbly)))
                   (when (and (on ?o ?b) (rolls-off ?o ?b)) (not (has-property ?o wobbly)))))))
