; 836: holding together a book whose binding has fallen apart.
(define (extension book-836)
  (:predicates (binds-book ?w - physobj ?b - physobj ?g - goal))   ; long enough to tie round it
  (:refine wrapAround
    :effect (forall (?g - goal) (when (binds-book ?w ?o ?g) (achieved ?g)))))
