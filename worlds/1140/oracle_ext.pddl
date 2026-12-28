; 1140: frying an egg on a campfire on a windy day.
(define (extension egg-1140)
  (:predicates (windbreak ?o - physobj) (sheltered) (lights ?t - physobj ?w - physobj) (burning ?w - physobj)
               (skillet-of ?s - physobj) (fry-goal ?x - physobj ?g - goal))
  (:refine putdown
    :effect (when (windbreak ?o) (sheltered)))
  (:refine useTool
    :effect (and (when (windbreak ?t) (sheltered))
                 (forall (?w - physobj) (when (and (lights ?t ?w) (sheltered)) (burning ?w)))))
  (:refine putOn
    :effect (forall (?w - physobj ?g - goal)
              (when (and (fry-goal ?top ?g) (skillet-of ?bottom) (on ?bottom ?w) (burning ?w)) (achieved ?g)))))
