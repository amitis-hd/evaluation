; 735: a flotation device for teaching children to swim.
(define (extension float-735)
  (:predicates
    (seals ?w - physobj)                             ; wrapped round something, it seals it shut
    (floats-sealed ?o - physobj ?g - goal)           ; sealed shut, it floats and holds a child up
    (floats-rolled ?o - physobj ?g - goal))          ; rolled up (folded) and taped, it floats like a noodle
  (:refine wrapAround
    :effect (forall (?g - goal)
              (when (and (seals ?w) (or (floats-sealed ?o ?g) (and (floats-rolled ?o ?g) (in-state ?o folded))))
                    (achieved ?g)))))
