(define (problem balloon-1258)
  (:domain everyday-oracle)
  (:objects balloon ruler scissors sticky-notes paper-clip pendant string cork bookshelf - physobj
            room - location
            balloon-shown - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at balloon room) (placed-at ruler room) (placed-at scissors room) (placed-at sticky-notes room) (placed-at paper-clip room) (placed-at pendant room) (placed-at string room) (placed-at cork room) (placed-at bookshelf room)
    (has-property balloon graspable) (has-property ruler graspable) (has-property scissors graspable) (has-property sticky-notes graspable) (has-property paper-clip graspable) (has-property pendant graspable) (has-property string graspable) (has-property cork graspable)
    (has-property string flexible) (has-property string long) (has-property sticky-notes sticky) (has-property paper-clip metal) (has-property scissors sharp)
    (has-property bookshelf heavy)
    (has-property bookshelf tall)        ; @stated "a tall bookshelf"
    (has-property pendant weak)          ; @stated "The pendant turns out to be too lightweight to act as a functional weight"
    (floats balloon)                     ; @hidden
    (ties-to string balloon)             ; @hidden
    (anchor bookshelf)                   ; @hidden
    (show-goal balloon balloon-shown)    ; @hidden
  )
  (:goal (achieved balloon-shown)))
