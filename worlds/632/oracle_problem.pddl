(define (problem tomato-632)
  (:domain everyday-oracle)
  (:objects hairdryer grater knife hot-rocks toaster glass-jar kettle tomatoes - physobj
            camp - location
            tomatoes-skinned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at hairdryer camp) (placed-at grater camp) (placed-at knife camp) (placed-at hot-rocks camp) (placed-at toaster camp) (placed-at glass-jar camp) (placed-at kettle camp) (placed-at tomatoes camp)
    (has-property hairdryer graspable) (has-property grater graspable) (has-property knife graspable) (has-property glass-jar graspable) (has-property kettle graspable) (has-property tomatoes graspable)
    (has-property hairdryer electric) (has-property toaster electric) (has-property glass-jar container) (has-property kettle container)
    (has-property tomatoes soft) (has-property grater metal) (has-property hot-rocks heavy)
    (has-property hot-rocks hot)         ; @stated "a pile of hot rocks"
    (in-state kettle broken)             ; @stated "the kettle has a tiny hole and cannot hold boiling water"
    (has-property knife blunt)           ; @stated "the knife is dull"
    (has-property grater has-gap)        ; @stated "the cheese grater has large holes"
    (blisters hot-rocks tomatoes)        ; @hidden
    (skin-goal tomatoes tomatoes-skinned) ; @hidden
  )
  (:goal (achieved tomatoes-skinned)))
