(define (problem musty-506)
  (:domain everyday-oracle)
  (:objects pantyhose crockpot essential-oil dryer-sheets soda-box baking-soda lemons - physobj
            apartment - location
            room-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at apartment)
    (placed-at pantyhose apartment) (placed-at crockpot apartment) (placed-at essential-oil apartment) (placed-at dryer-sheets apartment) (placed-at soda-box apartment) (placed-at lemons apartment) (inside baking-soda soda-box)
    (has-property pantyhose graspable) (has-property crockpot graspable) (has-property essential-oil graspable) (has-property dryer-sheets graspable) (has-property soda-box graspable) (has-property lemons graspable)
    (has-property pantyhose container) (has-property pantyhose porous) (has-property pantyhose flexible) (has-property soda-box container)
    (has-property baking-soda granular) (has-property essential-oil liquid) (has-property crockpot container) (has-property crockpot electric)
    (has-property crockpot small)          ; @stated "The crockpot is too small"
    (absorbs-odour baking-soda)            ; @hidden
    (scents essential-oil pantyhose room-fresh)   ; @hidden
  )
  (:goal (achieved room-fresh)))
