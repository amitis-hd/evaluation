; 1148: waking up on time without a working alarm.
(define (extension alarm-1148)
  (:predicates (vibration-alarm ?p - physobj) (wakes-near ?b - physobj ?g - goal))   ; set on ?b, its buzzing wakes you
  (:refine putOn
    :effect (forall (?g - goal) (when (and (vibration-alarm ?top) (in-state ?top used) (wakes-near ?bottom ?g)) (achieved ?g)))))
