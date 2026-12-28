; 916: boosting a small candle's light in a power cut.
(define (extension candle-916)
  (:predicates
    (reflector-lining ?w - physobj ?box - physobj)   ; lining ?box, it reflects light forward
    (lined ?box - physobj)
    (light-goal ?c - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (reflector-lining ?w ?o) (lined ?o)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (light-goal ?top ?g) (lined ?bottom)) (achieved ?g)))))
