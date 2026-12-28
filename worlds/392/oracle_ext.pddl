; 392: a wall clock loose after its screw fell out.
(define (extension clock-392)
  (:predicates
    (plugs ?i - physobj ?h - physobj)                 ; pushed into the worn hole, it gives a screw grip
    (plugs-when-modified ?i - physobj ?h - physobj)   ; only once reshaped (a snapped-off tip)
    (plugged ?h - physobj)
    (seats ?s - physobj ?h - physobj ?g - goal))      ; pushed into the plugged hole, it holds the clock
  (:refine insertObjectIntoGap
    :effect (and (when (or (plugs ?i ?obstacle) (and (in-state ?i modified) (plugs-when-modified ?i ?obstacle)))
                       (plugged ?obstacle))
                 (forall (?g - goal) (when (and (plugged ?obstacle) (seats ?i ?obstacle ?g)) (achieved ?g))))))
