; 890: warning people about a deep crack in the pavement.
(define (extension crack-890)
  (:predicates (marks-hazard ?o - physobj ?x - physobj ?g - goal))   ; set on ?x, it is easy to see and walk round
  (:refine putOn
    :effect (forall (?g - goal) (when (marks-hazard ?top ?bottom ?g) (achieved ?g)))))
