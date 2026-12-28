; 732: attaching a lane marker without clips.
(define (extension lane-732)
  (:predicates
    (loops ?r - physobj)                              ; tied onto, it slips over a hook like a clip
    (lane ?w - physobj ?anchor - physobj ?g - goal))  ; the marker's rope, and the hook it goes on
  (:refine hook
    :effect (forall (?w - physobj ?g - goal)
              (when (and (loops ?mech) (wrapped-around ?w ?mech) (lane ?w ?target ?g)) (achieved ?g)))))
