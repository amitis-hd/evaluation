; 875: filling water balloons with no tap or hose.
(define (extension balloons-875)
  (:predicates
    (water-source ?s - physobj)
    (nozzle ?b - physobj)                 ; squirts a controlled stream into a balloon's neck
    (balloon-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (forall (?w - physobj)
              (when (and (water-source ?s) (has-property ?o container) (inside ?w ?s))
                    (inside ?w ?o))))
  (:refine pour
    :effect (forall (?g - goal)
              (when (and (nozzle ?src) (balloon-goal ?dst ?g) (exists (?w - physobj) (inside ?w ?src))) (achieved ?g)))))
