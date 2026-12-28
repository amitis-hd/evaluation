(define (problem dolls-1752)
  (:domain everyday-agent)
  (:objects cling-wrap clothes tissue-paper rubber-bands wrapping-paper rice-socks dolls boxes - physobj
            room - location
            dolls-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cling-wrap room) (placed-at clothes room) (placed-at tissue-paper room) (placed-at rubber-bands room) (placed-at wrapping-paper room) (placed-at rice-socks room) (placed-at dolls room) (placed-at boxes room)
    (has-property clothes rigid)         ; @stated "the coarse fabric of the detailed clothes"
  )
  (:goal (and (achieved dolls-packed) (not (in-state dolls broken)))))
