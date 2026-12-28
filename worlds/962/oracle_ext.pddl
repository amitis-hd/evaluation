; 962: watering a far vegetable patch; the hose is short and the watering can leaks.
(define (extension water-962)
  (:predicates
    (water-source ?s - physobj)
    (plugs ?p - physobj ?c - physobj)
    (plugged ?c - physobj)
    (water-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (forall (?w - physobj)
              (when (and (water-source ?s) (has-property ?o container) (has-property ?w liquid)) (inside ?w ?o))))
  (:refine wrapAround
    :effect (when (plugs ?w ?o) (plugged ?o)))
  (:refine moveTo
    :effect (forall (?c - physobj ?w - physobj)
              (when (and (holding ?c) (in-state ?c broken) (not (plugged ?c)) (inside ?w ?c)) (not (inside ?w ?c)))))
  (:refine pour
    :effect (forall (?w - physobj ?g - goal)
              (when (and (inside ?w ?src) (has-property ?w liquid) (water-goal ?dst ?g) (not (has-property ?src small))) (achieved ?g)))))
