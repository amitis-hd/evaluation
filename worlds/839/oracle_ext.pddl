; 839: numbering book pages without a pen.
(define (extension number-839)
  (:predicates
    (writes-when-modified ?t - physobj ?b - physobj ?g - goal)      ; once broken down to a point
    (writes-when-inked ?t - physobj ?ink - physobj ?b - physobj ?g - goal))  ; once dipped in ?ink
  (:refine useTool
    :effect (forall (?b - physobj ?k - physobj ?g - goal)
              (when (and (or (actor-at ?b) (exists (?e - entity) (and (actor-at ?e) (placed-at ?b ?e))))
                         (or (and (writes-when-modified ?t ?b ?g) (in-state ?t modified))
                             (and (writes-when-inked ?t ?k ?b ?g) (dabbed ?t ?k))))
                    (achieved ?g)))))
