(define (problem dolls-1752)
  (:domain everyday-oracle)
  (:objects cling-wrap clothes tissue-paper rubber-bands wrapping-paper rice-socks dolls boxes - physobj
            room - location
            dolls-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cling-wrap room) (placed-at clothes room) (placed-at tissue-paper room) (placed-at rubber-bands room) (placed-at wrapping-paper room) (placed-at rice-socks room) (placed-at dolls room) (placed-at boxes room)
    (has-property cling-wrap graspable) (has-property clothes graspable) (has-property tissue-paper graspable) (has-property rubber-bands graspable) (has-property wrapping-paper graspable) (has-property rice-socks graspable) (has-property dolls graspable)
    (has-property boxes container) (has-property boxes rigid) (has-property tissue-paper soft) (has-property rice-socks soft) (has-property rice-socks heavy)
    (has-property dolls fragile) (has-property dolls precious)
    (has-property clothes rigid)         ; @stated "the coarse fabric of the detailed clothes"
    (soft-wrap tissue-paper dolls) (scratches clothes dolls) (padding rice-socks)   ; @hidden
    (pack-goal boxes dolls dolls-packed) ; @hidden
  )
  (:goal (and (achieved dolls-packed) (not (in-state dolls broken)))))
