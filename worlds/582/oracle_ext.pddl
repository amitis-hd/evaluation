; 582: lighting a dark room without the lamp or the candle.
(define (extension light-582)
  (:predicates (diffuses ?top - physobj ?light - physobj ?g - goal))   ; set on the lit ?light, it spreads its beam round the room
  (:refine putOn
    :effect (forall (?g - goal) (when (and (diffuses ?top ?bottom ?g) (in-state ?bottom used)) (achieved ?g))))
  (:refine useTool
    :effect (when (has-property ?t hot) (in-state ?t broken))))
