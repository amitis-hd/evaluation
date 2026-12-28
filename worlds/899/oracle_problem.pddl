(define (problem stand-899)
  (:domain everyday-oracle)
  (:objects sanitizer mug book pencil safety-pin keys mirror glasses sticky-notes smartphone - physobj
            room - location
            phone-standing - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at sanitizer room) (placed-at mug room) (placed-at book room) (placed-at pencil room) (placed-at safety-pin room) (placed-at keys room) (placed-at mirror room) (placed-at glasses room) (placed-at sticky-notes room) (placed-at smartphone room)
    (has-property sanitizer graspable) (has-property mug graspable) (has-property book graspable) (has-property pencil graspable) (has-property safety-pin graspable) (has-property keys graspable) (has-property mirror graspable) (has-property glasses graspable) (has-property sticky-notes graspable) (has-property smartphone graspable)
    (has-property mug container) (has-property mug rigid) (has-property book flexible) (has-property pencil thin) (has-property keys metal)
    (has-property mirror fragile) (has-property smartphone electric) (has-property smartphone fragile)
    (has-property sticky-notes soft)     ; @stated "The stack of sticky notes is too soft and collapses"
    (props-up mug smartphone phone-standing)                ; @hidden
    (props-up-when-folded book smartphone phone-standing)   ; @hidden
  )
  (:goal (achieved phone-standing)))
