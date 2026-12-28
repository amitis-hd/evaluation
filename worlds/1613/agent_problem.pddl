(define (problem sign-1613)
  (:domain everyday-agent)
  (:objects pencil post-it broom gum hanger duct-tape sign lamp-post - physobj
            street - location
            sign-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at street)
    (placed-at pencil street) (placed-at post-it street) (placed-at broom street) (placed-at gum street) (placed-at hanger street) (placed-at duct-tape street) (placed-at sign street) (placed-at lamp-post street)
    (has-property lamp-post tall)        ; @stated "a high lamp post"
    (in-state pencil broken)             ; @stated "a broken pencil with no eraser left"
    (has-property post-it weak)          ; @stated "a non-sticky Post-it note which can't hold weight by itself"
    (has-property broom weak)            ; @stated "a flimsy broom"
    (has-property gum rigid)             ; @stated "chewing gum that hardens quickly"
    (has-property hanger hook-shaped)    ; @stated "a hook-shaped coat hanger"
    (has-property duct-tape weak)        ; @stated "duct tape that's not sticky due to the scorching heat"
  )
  (:goal (achieved sign-up)))
