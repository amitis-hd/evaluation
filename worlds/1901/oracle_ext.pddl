; 1901: driving a snake out of the garden.
(define (extension snake-1901)
  (:predicates (sprays ?s - physobj) (shoos ?b - physobj) (repel-goal ?x - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal) (when (and (sprays ?t) (repel-goal ?x ?g) (actor-at ?x)) (achieved ?g))))
  (:refine dab
    :effect (forall (?g - goal) (when (and (shoos ?o) (repel-goal ?s ?g)) (achieved ?g)))))
