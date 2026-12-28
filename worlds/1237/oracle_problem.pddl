(define (problem suitcase-1237)
  (:domain everyday-oracle)
  (:objects string hair-tie eraser belt nail-file shoelace paperclip suitcase zipper-pulls - physobj
            room - location
            case-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at string room) (placed-at hair-tie room) (placed-at eraser room) (placed-at belt room) (placed-at nail-file room) (placed-at shoelace room) (placed-at paperclip room) (placed-at suitcase room)
    (has-property string graspable) (has-property hair-tie graspable) (has-property eraser graspable) (has-property belt graspable) (has-property nail-file graspable) (has-property shoelace graspable) (has-property paperclip graspable)
    (placed-at zipper-pulls suitcase) (has-property string flexible) (has-property shoelace flexible) (has-property hair-tie flexible) (has-property belt flexible)
    (in-state suitcase broken)           ; @stated "The lock on your suitcase is broken"
    (has-property suitcase large)        ; @stated "a large industrial-size one"
    (has-property belt short)            ; @stated "the belt won't wrap completely around it"
    (binds-pulls shoelace zipper-pulls case-secured) (binds-pulls string zipper-pulls case-secured)   ; @hidden
  )
  (:goal (achieved case-secured)))
