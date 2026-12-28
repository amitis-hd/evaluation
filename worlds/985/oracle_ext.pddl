; 985: cleaning up fine sawdust without a vacuum.
(define (extension sawdust-985)
  (:predicates
    (scrapes ?t - physobj ?x - physobj ?g - goal)    ; dabbed at ?x, it pushes even the fine dust along in one piece
    (pan ?p - physobj)
    (blows-about ?t - physobj ?x - physobj))
  (:refine dab
    :effect (forall (?p - physobj ?g - goal)
              (when (and (scrapes ?o ?s ?g) (holding ?p) (pan ?p)) (achieved ?g))))
  (:refine useTool
    :effect (forall (?x - physobj) (when (blows-about ?t ?x) (in-state ?x broken)))))
