; 851: vacuum-packing a comforter into a small suitcase; the garbage bag tears easily.
(define (extension comforter-851)
  (:predicates
    (vacuum-bag ?b - physobj)            ; air sucked out of it squashes what is in it
    (reinforces ?w - physobj ?b - physobj)
    (sucks ?v - physobj)
    (compressed ?x - physobj)
    (packs-into ?x - physobj ?s - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?x - physobj ?b - physobj)
              (when (and (sucks ?t) (vacuum-bag ?b) (on ?x ?b))
                    (and (when (exists (?w - physobj) (and (reinforces ?w ?b) (wrapped-around ?w ?b))) (compressed ?x))
                         (when (not (exists (?w - physobj) (and (reinforces ?w ?b) (wrapped-around ?w ?b)))) (in-state ?b broken))))))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (packs-into ?top ?bottom ?g) (compressed ?top)) (achieved ?g)))))
