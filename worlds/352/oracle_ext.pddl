; 352: cloudy fish-tank water, no filter.
(define (extension tank-352)
  (:predicates
    (strains ?w - physobj)                    ; fine enough to filter the water
    (funnels ?d - physobj)                    ; a funnel: what is poured into it runs out below
    (clears-through ?x - physobj ?g - goal))  ; poured through a strainer, ?x comes out clear
  ; dipping a container into a liquid's container fills it
  (:refine dab
    :effect (forall (?x - physobj)
              (when (and (inside ?x ?s) (has-property ?x liquid) (has-property ?o container)) (inside ?x ?o))))
  ; pouring through a funnel covered by, or lined with, a strainer that sits on a container filters it
  (:refine pour
    :effect (forall (?x - physobj ?g - goal)
              (when (and (inside ?x ?src) (clears-through ?x ?g) (funnels ?dst)
                         (exists (?t - physobj) (and (on ?dst ?t) (has-property ?t container) (not (= ?t ?src))))
                         (exists (?w - physobj) (and (strains ?w) (not (= ?w ?src))
                                                     (or (wrapped-around ?w ?dst) (on ?w ?dst)))))
                    (achieved ?g)))))
