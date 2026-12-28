; 2100: a mini greenhouse without a dome. The seedlings are on the tray.
(define (extension gh-2100)
  (:predicates (humidifier ?s - physobj) (cover ?c - physobj) (wet ?s - physobj) (humid ?t - physobj) (house-goal ?t - physobj ?g - goal))
  (:refine pour
    :effect (when (and (humidifier ?dst) (exists (?l - physobj) (and (inside ?l ?src) (has-property ?l liquid)))) (wet ?dst)))
  (:refine putOn
    :effect (when (and (humidifier ?top) (wet ?top)) (humid ?bottom)))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (cover ?w) (humid ?o) (house-goal ?o ?g)) (achieved ?g)))))
