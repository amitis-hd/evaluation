(define (problem tomato-632)
  (:domain everyday-agent)
  (:objects hairdryer grater knife hot-rocks toaster glass-jar kettle tomatoes - physobj
            camp - location
            tomatoes-skinned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at hairdryer camp) (placed-at grater camp) (placed-at knife camp) (placed-at hot-rocks camp) (placed-at toaster camp) (placed-at glass-jar camp) (placed-at kettle camp) (placed-at tomatoes camp)
    (has-property hot-rocks hot)         ; @stated "a pile of hot rocks"
    (in-state kettle broken)             ; @stated "the kettle has a tiny hole and cannot hold boiling water"
    (has-property knife blunt)           ; @stated "the knife is dull"
    (has-property grater has-gap)        ; @stated "the cheese grater has large holes"
  )
  (:goal (achieved tomatoes-skinned)))
