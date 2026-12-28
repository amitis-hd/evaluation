; 862: levelling a shelf without a spirit level.
(define (extension level-862)
  (:predicates
    (shows-tilt ?o - physobj)          ; set on a surface, it shows which way it slopes (rolls or runs)
    (tilted ?s - physobj)
    (tilt-shown ?s - physobj)
    (level-goal ?s - physobj ?g - goal))
  (:refine putOn
    :effect (when (and (shows-tilt ?top) (tilted ?bottom)) (tilt-shown ?bottom)))
  (:refine pour
    :effect (when (and (tilted ?dst) (exists (?w - physobj) (and (inside ?w ?src) (has-property ?w liquid)))) (tilt-shown ?dst)))
  (:refine press
    :effect (forall (?g - goal) (when (and (tilt-shown ?o) (level-goal ?o ?g)) (achieved ?g)))))
