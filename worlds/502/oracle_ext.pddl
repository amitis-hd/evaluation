; 502: a dining-table centrepiece.
(define (extension centre-502)
  (:predicates (decorates ?top - physobj ?bottom - physobj ?g - goal))   ; ?top set on ?bottom, on the table, makes a centrepiece
  (:refine putOn
    :effect (forall (?g - goal ?t - physobj)
              (when (and (decorates ?top ?bottom ?g) (on ?bottom ?t) (has-property ?t supports-weight)) (achieved ?g)))))
