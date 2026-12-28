; 481: a clothesline between two trees too far apart for the paracord.
(define (extension line-481)
  (:predicates
    (bridges ?b - physobj ?t1 - physobj ?t2 - physobj)   ; tied to ?t1, ?b sticks out far enough towards ?t2
    (spans ?x - physobj ?y - physobj)                     ; a line from ?x to ?y is now short enough
    (line-cord ?w - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (and (forall (?t2 - physobj) (when (bridges ?a ?b ?t2) (spans ?a ?t2)))
                 (when (and (not (has-property ?b graspable)) (has-property ?a long))   ; lashed to a fixed thing, it stays there
                       (and (not (holding ?a))
                            (forall (?h - hand) (when (in-hand ?a ?h) (and (not (in-hand ?a ?h)) (free ?h))))
                            (forall (?e - entity) (when (actor-at ?e) (placed-at ?a ?e)))))))
  (:refine wrapAround
    :effect (forall (?g - goal ?x - physobj ?y - physobj)
              (when (and (line-cord ?w ?g) (spans ?x ?y)
                         (or (and (= ?o ?x) (wrapped-around ?w ?y)) (and (= ?o ?y) (wrapped-around ?w ?x))))
                    (achieved ?g)))))
