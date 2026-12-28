(define (problem number-839)
  (:domain everyday-oracle)
  (:objects eyeliner watercolors soda-can coal pages - physobj
            library - location
            pages-numbered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at library)
    (placed-at eyeliner library) (placed-at watercolors library) (placed-at soda-can library) (placed-at coal library) (placed-at pages library)
    (has-property eyeliner graspable) (has-property watercolors graspable) (has-property soda-can graspable) (has-property coal graspable)
    (has-property watercolors liquid) (has-property soda-can metal) (has-property soda-can thin) (has-property coal rigid)
    (has-property soda-can sharp)        ; @stated "a cut-up soda can"
    (has-property coal large)            ; @stated "the piece of coal is too large and clumsily shaped"
    (in-state eyeliner broken)           ; @stated "the eyeliner has dried out"
    (writes-when-modified coal pages pages-numbered)                ; @hidden
    (writes-when-inked soda-can watercolors pages pages-numbered)   ; @hidden
  )
  (:goal (achieved pages-numbered)))
