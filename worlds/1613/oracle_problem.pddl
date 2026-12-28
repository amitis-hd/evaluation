(define (problem sign-1613)
  (:domain everyday-oracle)
  (:objects pencil post-it broom gum hanger duct-tape sign lamp-post - physobj
            street - location
            sign-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at street)
    (placed-at pencil street) (placed-at post-it street) (placed-at broom street) (placed-at gum street) (placed-at hanger street) (placed-at duct-tape street) (placed-at sign street) (placed-at lamp-post street)
    (has-property pencil graspable) (has-property post-it graspable) (has-property broom graspable) (has-property gum graspable) (has-property hanger graspable) (has-property duct-tape graspable) (has-property sign graspable)
    (has-property hanger metal) (has-property hanger thin) (has-property sign thin) (has-property broom long)
    (has-property lamp-post tall)        ; @stated "a high lamp post"
    (in-state pencil broken)             ; @stated "a broken pencil with no eraser left"
    (has-property post-it weak)          ; @stated "a non-sticky Post-it note which can't hold weight by itself"
    (has-property broom weak)            ; @stated "a flimsy broom"
    (has-property gum rigid)             ; @stated "chewing gum that hardens quickly"
    (has-property hanger hook-shaped)    ; @stated "a hook-shaped coat hanger"
    (has-property duct-tape weak)        ; @stated "duct tape that's not sticky due to the scorching heat"
    (ties-to hanger sign)                ; @hidden
    (lifter broom) (hanger-hook hanger) (post-site lamp-post sign-up)   ; @hidden
  )
  (:goal (achieved sign-up)))
