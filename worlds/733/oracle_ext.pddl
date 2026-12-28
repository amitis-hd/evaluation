; 733: a makeshift water-polo goal.
(define (extension polo-733)
  (:predicates
    (goal-spot ?e - entity)
    (goal-frame ?o - physobj ?g - goal)                  ; set down there, it serves as the goal
    (marks ?o - physobj ?m - physobj ?g - goal))         ; set down there with ?m, the two mark the posts
  (:refine putdown
    :effect (forall (?e - entity ?m - physobj ?g - goal)
              (when (and (actor-at ?e) (goal-spot ?e)
                         (or (goal-frame ?o ?g) (and (marks ?o ?m ?g) (placed-at ?m ?e))))
                    (achieved ?g)))))
