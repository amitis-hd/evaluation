(define (problem bee-1953)
  (:domain everyday-oracle)
  (:objects straw spoon ice-cube string paperclip tree-hole bee - physobj
            picnic - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at picnic)
    (placed-at straw picnic) (placed-at spoon picnic) (placed-at ice-cube picnic) (placed-at string picnic) (placed-at paperclip picnic) (placed-at tree-hole picnic)
    (has-property straw graspable) (has-property spoon graspable) (has-property ice-cube graspable) (has-property string graspable) (has-property paperclip graspable)
    (in-gap bee tree-hole) (out-of-reach bee)   ; "a small bee is stuck in a tiny hole in the tree"
    (has-property bee fragile) (has-property tree-hole has-gap) (has-property straw thin) (has-property straw soft) (has-property string flexible)
    (has-property spoon sharp)           ; @stated "a spoon with a somewhat sharp edge"
    (has-property ice-cube small)        ; @stated "a tiny ice cube that is quickly melting"
    (has-property paperclip sharp)       ; @stated "a paperclip that is rusted and bent out of shape"
    (perch straw)                        ; @hidden
  )
  (:goal (and (not (in-gap bee tree-hole)) (not (in-state bee broken)))))
