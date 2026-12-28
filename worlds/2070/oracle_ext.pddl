; 2070: a ball caught in a dense tree.
(define (extension ball-2070)
  (:predicates (dense-tree ?b - physobj))
  (:refine throw
    :effect (and)))
