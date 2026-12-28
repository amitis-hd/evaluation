; 768: eating sushi without chopsticks.
(define (extension sushi-768)
  (:predicates
    (eats-with ?t - physobj ?x - physobj ?g - goal)   ; used on ?x, ?t serves as chopsticks
    (finger-food ?x - physobj ?g - goal))             ; fine to eat by hand
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal)
              (when (and (eats-with ?t ?x ?g) (or (actor-at ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))))
                    (achieved ?g))))
  (:refine pickup
    :effect (forall (?g - goal) (when (finger-food ?o ?g) (achieved ?g)))))
