(define (problem pillow-478)
  (:domain everyday-oracle)
  (:objects water-bottle book towel pot float socks clothes lantern dry-bag - physobj
            camp - location
            pillow-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at water-bottle camp) (placed-at book camp) (placed-at towel camp) (placed-at pot camp) (placed-at float camp) (placed-at socks camp) (placed-at clothes camp) (placed-at lantern camp) (placed-at dry-bag camp)
    (has-property water-bottle graspable) (has-property book graspable) (has-property towel graspable) (has-property pot graspable) (has-property float graspable) (has-property socks graspable) (has-property clothes graspable) (has-property lantern graspable) (has-property dry-bag graspable)
    (has-property towel soft) (has-property socks soft) (has-property clothes soft) (has-property dry-bag container) (has-property dry-bag flexible) (has-property pot container)
    (has-property pot rigid) (has-property book rigid) (has-property float flexible) (has-property lantern electric)
    (has-property water-bottle container)   ; @stated "an empty water bottle"
    (has-property dry-bag large)            ; @stated "a large dry bag"
    (has-property float small)              ; @stated "a small inflatable float"
    (in-state float broken)                 ; @stated "with a slow leak"
    (stuffs clothes dry-bag pillow-made)    ; @hidden
    (stuffs towel dry-bag pillow-made)      ; @hidden
  )
  (:goal (achieved pillow-made)))
