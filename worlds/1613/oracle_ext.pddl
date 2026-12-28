; 1613: putting a sign up on a high lamp post.
(define (extension sign-1613)
  (:predicates (ties-to ?w - physobj ?o - physobj) (lifter ?b - physobj) (hanger-hook ?h - physobj) (post-site ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w))))
  (:refine useTool
    :effect (forall (?h - physobj ?s - physobj ?x - physobj ?g - goal)
              (when (and (lifter ?t) (holding ?h) (hanger-hook ?h) (connected ?h ?s) (actor-at ?x) (post-site ?x ?g)) (achieved ?g)))))
