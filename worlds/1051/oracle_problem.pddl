(define (problem lens-1051)
  (:domain everyday-oracle)
  (:objects paperclip balloon plastic-wrap rubber-band cardboard cookies water - physobj
            classroom - location
            lens-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at classroom)
    (placed-at paperclip classroom) (placed-at balloon classroom) (placed-at plastic-wrap classroom) (placed-at rubber-band classroom) (placed-at cardboard classroom) (placed-at cookies classroom) (placed-at water classroom)
    (has-property paperclip graspable) (has-property balloon graspable) (has-property plastic-wrap graspable) (has-property rubber-band graspable) (has-property cardboard graspable) (has-property cookies graspable)
    (has-property paperclip metal) (has-property paperclip thin) (has-property plastic-wrap flexible) (has-property plastic-wrap thin) (has-property water liquid)
    (has-property rubber-band flexible) (has-property cardboard rigid)
    (in-state balloon broken)            ; @stated "a balloon ... has a tiny hole in it"
    (lens-when-modified paperclip water lens-made)   ; @hidden
  )
  (:goal (achieved lens-made)))
