; 388: a curtain-rod bracket torn out of the ceiling, leaving a hole.
(define (extension bracket-388)
  (:predicates
    (plugs ?i - physobj ?h - physobj)               ; pushed into the hole, it gives a screw grip
    (plugs-when-folded ?i - physobj ?h - physobj)
    (plugged ?h - physobj)
    (fastens ?t - physobj ?h - physobj ?g - goal)    ; used here on a plugged hole, it drives the screw home
    (mounts ?b - physobj ?h - physobj ?g - goal))    ; held to the hole, it can be fastened
  (:refine insertObjectIntoGap
    :effect (when (or (plugs ?i ?obstacle) (and (in-state ?i folded) (plugs-when-folded ?i ?obstacle)))
                  (plugged ?obstacle)))
  (:refine useTool
    :effect (forall (?h - physobj ?b - physobj ?g - goal)
              (when (and (actor-at ?h) (plugged ?h) (fastens ?t ?h ?g) (holding ?b) (mounts ?b ?h ?g))
                    (achieved ?g)))))
