(define (problem paint-1598)
  (:domain everyday-oracle)
  (:objects blender ink scissors newspaper flour food-coloring - physobj
            studio - location
            paint-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at studio)
    (placed-at blender studio) (placed-at ink studio) (placed-at scissors studio) (placed-at newspaper studio) (placed-at flour studio) (placed-at food-coloring studio)
    (has-property blender graspable) (has-property ink graspable) (has-property scissors graspable) (has-property newspaper graspable) (has-property flour graspable) (has-property food-coloring graspable)
    (has-property ink liquid) (has-property food-coloring liquid) (has-property flour granular) (has-property flour container)
    (has-property food-coloring weak)    ; @stated "the food coloring fails to exhibit vibrant colors"
    (has-property blender small)         ; @stated "the blender is of a miniature size"
    (has-property newspaper fragile)     ; @stated "an old, brittle newspaper"
    (pigment ink) (binder flour paint-made)   ; @hidden
  )
  (:goal (achieved paint-made)))
