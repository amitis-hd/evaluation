; ORACLE domain: shared/everyday_domain.pddl + task-specific refinements (generated, do not edit)
(define (domain everyday-oracle)
  (:requirements
    :strips
    :typing
    :negative-preconditions
    :disjunctive-preconditions
    :equality
    :existential-preconditions
    :universal-preconditions
    :conditional-effects)
  (:types
    entity
    goal
    bodypart
    property
    objstate
    -
    object
    physobj
    location
    -
    entity
    hand
    arm
    -
    bodypart)
  (:constants
    left-hand
    right-hand
    -
    hand
    left-arm
    right-arm
    -
    arm
    graspable
    heavy
    fragile
    rigid
    flexible
    long
    short
    thin
    sharp
    blunt
    sticky
    absorbent
    soft
    waterproof
    container
    openable
    has-gap
    liquid
    granular
    hot
    electric
    powered
    magnetic
    metal
    hook-shaped
    climbable
    supports-weight
    weak
    stable
    wobbly
    sealed
    precious
    small
    large
    porous
    tall
    -
    property
    opened
    folded
    twisted
    modified
    disassembled
    plucked
    used
    wiggled
    pressed
    broken
    steadied
    -
    objstate)
  (:predicates
    (actor-at ?e - entity)
    (on-ground)
    (elevated)
    (standing-on ?o - physobj)
    (fallen)
    (free ?h - hand)
    (in-hand ?o - physobj ?h - hand)
    (holding ?o - physobj)
    (extended ?a - arm)
    (rotated ?h - hand)
    (placed-at ?o - physobj ?e - entity)
    (on ?top - physobj ?bottom - physobj)
    (inside ?x - physobj ?c - physobj)
    (in-gap ?x - physobj ?g - physobj)
    (high ?o - physobj)
    (out-of-reach ?o - physobj)
    (part-of ?p - physobj ?w - physobj)
    (connected ?a - physobj ?b - physobj)
    (wrapped-around ?w - physobj ?o - physobj)
    (inserted ?i - physobj ?g - physobj)
    (hooked ?m - physobj ?t - physobj)
    (struck ?target - entity ?o - physobj)
    (dabbed ?o - physobj ?s - physobj)
    (poked ?t - physobj ?x - physobj)
    (dug-at ?e - entity)
    (walked)
    (achieved ?g - goal)
    (has-property ?o - physobj ?p - property)
    (in-state ?o - physobj ?s - objstate)
    (holds-door-open ?i - physobj ?gap - physobj ?g - goal)
    (holds-when-wadded ?i - physobj ?gap - physobj ?g - goal)
    (props-door ?o - physobj ?e - entity ?g - goal)
    (gap-under ?gap - physobj ?o - physobj)
    (damaged-by ?o - physobj ?e - entity))
  (:action moveto
    :parameters (?e - entity)
    :precondition (on-ground)
    :effect (and (forall (?x - entity) (when (actor-at ?x) (and (not (actor-at ?x))))) (actor-at ?e)))
  (:action walk
    :parameters ()
    :precondition (on-ground)
    :effect (and (walked)))
  (:action climbonobject
    :parameters (?o - physobj)
    :precondition (and
                   (on-ground)
                   (actor-at ?o)
                   (has-property ?o supports-weight)
                   (not (high ?o))
                   (not (has-property ?o tall))
                   (not (out-of-reach ?o)))
    :effect (and
             (when (or (not (has-property ?o wobbly)) (in-state ?o steadied))
               (and (standing-on ?o) (elevated) (not (on-ground))))
             (when (and (has-property ?o wobbly) (not (in-state ?o steadied))) (and (fallen)))))
  (:action climbdown
    :parameters (?o - physobj)
    :precondition (standing-on ?o)
    :effect (and (not (standing-on ?o)) (not (elevated)) (on-ground)))
  (:action pickup
    :parameters (?o - physobj)
    :precondition (and
                   (has-property ?o graspable)
                   (not (holding ?o))
                   (not (out-of-reach ?o))
                   (or (free left-hand) (free right-hand))
                   (or (not (high ?o)) (elevated))
                   (forall (?w - physobj) (not (part-of ?o ?w)))
                   (or
                     (actor-at ?o)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))
                     (exists (?b - physobj) (and (actor-at ?b) (on ?o ?b)))
                     (exists (?b - physobj ?e - entity)
                       (and (standing-on ?b) (placed-at ?b ?e) (placed-at ?o ?e)))))
    :effect (and
             (holding ?o)
             (when (free left-hand) (and (in-hand ?o left-hand) (not (free left-hand))))
             (when (and (not (free left-hand)) (free right-hand))
               (and (in-hand ?o right-hand) (not (free right-hand))))
             (forall (?e - entity) (when (placed-at ?o ?e) (and (not (placed-at ?o ?e)))))
             (forall (?b - physobj) (when (on ?o ?b) (and (not (on ?o ?b)))))
             (forall (?c - physobj) (when (inside ?o ?c) (and (not (inside ?o ?c)))))
             (forall (?e - entity)
               (when (and (actor-at ?o) (placed-at ?o ?e)) (and (actor-at ?e) (not (actor-at ?o)))))
             (forall (?b - physobj)
               (when (and (actor-at ?o) (on ?o ?b)) (and (actor-at ?b) (not (actor-at ?o)))))))
  (:action putdown
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and
             (not (holding ?o))
             (forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h))))
             (forall (?e - entity)
               (when (and (actor-at ?e) (not (= ?e ?o))) (and (placed-at ?o ?e))))
             (forall (?e - entity)
               (forall (?g - goal)
                 (when (and (actor-at ?e) (props-door ?o ?e ?g)) (and (achieved ?g)))))
             (forall (?e - entity)
               (when (and (actor-at ?e) (damaged-by ?o ?e)) (and (in-state ?o broken))))))
  (:action puton
    :parameters (?top - physobj ?bottom - physobj)
    :precondition (and
                   (holding ?top)
                   (actor-at ?bottom)
                   (not (= ?top ?bottom))
                   (or (and (not (high ?bottom)) (not (has-property ?bottom tall))) (elevated)))
    :effect (and
             (on ?top ?bottom)
             (placed-at ?top ?bottom)
             (not (holding ?top))
             (forall (?h - hand) (when (in-hand ?top ?h) (and (not (in-hand ?top ?h)) (free ?h))))))
  (:action putunder
    :parameters (?under - physobj ?over - physobj)
    :precondition (and
                   (holding ?under)
                   (actor-at ?over)
                   (not (= ?under ?over))
                   (not (has-property ?over heavy))
                   (not (high ?over))
                   (forall (?w - physobj) (not (part-of ?over ?w))))
    :effect (and
             (on ?over ?under)
             (placed-at ?over ?under)
             (not (holding ?under))
             (forall (?h - hand)
               (when (in-hand ?under ?h) (and (not (in-hand ?under ?h)) (free ?h))))
             (forall (?e - entity)
               (when (placed-at ?over ?e) (and (placed-at ?under ?e) (not (placed-at ?over ?e)))))
             (forall (?b - physobj) (when (on ?over ?b) (and (on ?under ?b) (not (on ?over ?b)))))
             (forall (?gap - physobj)
               (forall (?g - goal)
                 (when (and (gap-under ?gap ?over) (or (holds-door-open ?under ?gap ?g) (and (in-state ?under modified) (holds-when-wadded ?under ?gap ?g))))
                   (and (achieved ?g)))))
             (forall (?gap - physobj)
               (when (and (gap-under ?gap ?over) (damaged-by ?under ?gap))
                 (and (in-state ?under broken))))))
  (:action extendarm
    :parameters (?a - arm)
    :precondition (not (extended ?a))
    :effect (and (extended ?a)))
  (:action retractarm
    :parameters (?a - arm)
    :precondition (extended ?a)
    :effect (and
             (not (extended ?a))
             (forall (?t - physobj)
               (forall (?x - physobj)
                 (when (and (hooked ?t ?x) (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (hooked ?t ?x)) (not (out-of-reach ?x)) (not (high ?x))))))
             (forall (?t - physobj)
               (forall (?x - physobj)
                 (forall (?g - physobj)
                   (when (and (hooked ?t ?x) (in-gap ?x ?g)) (and (not (in-gap ?x ?g)))))))
             (forall (?t - physobj)
               (forall (?x - physobj)
                 (forall (?e - entity)
                   (when (and (hooked ?t ?x) (actor-at ?e)) (and (placed-at ?x ?e))))))
             (forall (?t - physobj)
               (forall (?g - physobj) (when (inserted ?t ?g) (and (not (inserted ?t ?g))))))))
  (:action insertobjectintogap
    :parameters (?i - physobj ?obstacle - physobj)
    :precondition (and
                   (has-property ?obstacle has-gap)
                   (actor-at ?obstacle)
                   (not (= ?i ?obstacle))
                   (or (holding ?i) (exists (?y - physobj) (and (holding ?y) (connected ?y ?i)))))
    :effect (and
             (inserted ?i ?obstacle)
             (forall (?g - goal)
               (when (or (holds-door-open ?i ?obstacle ?g) (and (in-state ?i modified) (holds-when-wadded ?i ?obstacle ?g)))
                 (and (achieved ?g))))
             (when (damaged-by ?i ?obstacle) (and (in-state ?i broken)))))
  (:action hook
    :parameters (?mech - physobj ?target - physobj)
    :precondition (and
                   (not (= ?mech ?target))
                   (or
                     (holding ?mech)
                     (exists (?y - physobj) (and (holding ?y) (connected ?y ?mech))))
                   (or
                     (and (actor-at ?target) (not (high ?target)) (not (out-of-reach ?target)))
                     (exists (?g - physobj) (and (in-gap ?target ?g) (inserted ?mech ?g)))
                     (and
                       (high ?target)
                       (actor-at ?target)
                       (has-property ?mech long)
                       (has-property ?mech rigid))))
    :effect (and (hooked ?mech ?target)))
  (:action sweep
    :parameters (?a - arm)
    :precondition (extended ?a)
    :effect (and
             (forall (?t - physobj)
               (forall (?x - physobj)
                 (forall (?g - physobj)
                   (when (and (inserted ?t ?g) (in-gap ?x ?g) (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                     (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
             (forall (?t - physobj)
               (forall (?x - physobj)
                 (when (and (high ?x) (actor-at ?x) (has-property ?t long) (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (high ?x)) (not (out-of-reach ?x))))))))
  (:action connecttwoobjects
    :parameters (?a - physobj ?b - physobj)
    :precondition (and
                   (not (= ?a ?b))
                   (holding ?a)
                   (or
                     (holding ?b)
                     (actor-at ?b)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?b ?e))))
                   (or
                     (has-property ?a sticky)
                     (has-property ?b sticky)
                     (exists (?c - physobj)
                       (and
                         (not (= ?c ?a))
                         (not (= ?c ?b))
                         (or
                           (has-property ?c sticky)
                           (and (has-property ?c flexible) (has-property ?c long)))
                         (or
                           (holding ?c)
                           (actor-at ?c)
                           (exists (?e - entity) (and (actor-at ?e) (placed-at ?c ?e))))))))
    :effect (and (connected ?a ?b) (connected ?b ?a)))
  (:action wraparound
    :parameters (?w - physobj ?o - physobj)
    :precondition (and
                   (not (= ?w ?o))
                   (holding ?w)
                   (or
                     (holding ?o)
                     (actor-at ?o)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (and (wrapped-around ?w ?o)))
  (:action takeapartobject
    :parameters (?o - physobj)
    :precondition (or (holding ?o) (actor-at ?o))
    :effect (and
             (in-state ?o disassembled)
             (forall (?p - physobj) (when (part-of ?p ?o) (and (not (part-of ?p ?o)))))
             (forall (?p - physobj)
               (forall (?e - entity)
                 (when (and (part-of ?p ?o) (actor-at ?e)) (and (placed-at ?p ?e)))))))
  (:action modifyform
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and (in-state ?o modified)))
  (:action fold
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and (in-state ?o folded)))
  (:action twist
    :parameters (?o - physobj)
    :precondition (holding ?o)
    :effect (and (in-state ?o twisted)))
  (:action rotate
    :parameters (?h - hand)
    :effect (and
             (when (rotated ?h) (and (not (rotated ?h))))
             (when (not (rotated ?h)) (and (rotated ?h)))))
  (:action wigglehand
    :parameters ()
    :effect (and (forall (?o - physobj) (when (holding ?o) (and (in-state ?o wiggled))))))
  (:action pluck
    :parameters (?o - physobj)
    :precondition (and
                   (not (out-of-reach ?o))
                   (or (not (high ?o)) (elevated))
                   (exists (?w - physobj) (and (part-of ?o ?w) (actor-at ?w))))
    :effect (and
             (in-state ?o plucked)
             (forall (?w - physobj)
               (when (part-of ?o ?w) (and (not (part-of ?o ?w)) (placed-at ?o ?w))))))
  (:action dab
    :parameters (?o - physobj ?s - physobj)
    :precondition (and
                   (holding ?o)
                   (not (= ?o ?s))
                   (or (actor-at ?s) (exists (?e - entity) (and (actor-at ?e) (placed-at ?s ?e)))))
    :effect (and (dabbed ?o ?s)))
  (:action press
    :parameters (?o - physobj)
    :precondition (or
                   (holding ?o)
                   (actor-at ?o)
                   (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e))))
    :effect (and (in-state ?o pressed)))
  (:action poke
    :parameters (?t - physobj ?x - physobj)
    :precondition (and
                   (holding ?t)
                   (not (= ?t ?x))
                   (or
                     (actor-at ?x)
                     (holding ?x)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))))
    :effect (and (poked ?t ?x)))
  (:action pour
    :parameters (?src - physobj ?dst - physobj)
    :precondition (and
                   (holding ?src)
                   (not (= ?src ?dst))
                   (or
                     (holding ?dst)
                     (actor-at ?dst)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?dst ?e)))))
    :effect (and
             (forall (?x - physobj)
               (when (inside ?x ?src) (and (not (inside ?x ?src)) (inside ?x ?dst))))))
  (:action throw
    :parameters ()
    :precondition (exists (?o - physobj) (holding ?o))
    :effect (and
             (forall (?o - physobj) (when (holding ?o) (and (not (holding ?o)))))
             (forall (?o - physobj)
               (forall (?h - hand) (when (in-hand ?o ?h) (and (not (in-hand ?o ?h)) (free ?h)))))
             (forall (?o - physobj)
               (forall (?e - entity)
                 (when (and (holding ?o) (actor-at ?e)) (and (struck ?e ?o) (placed-at ?o ?e)))))))
  (:action open
    :parameters (?o - physobj)
    :precondition (and
                   (has-property ?o openable)
                   (or
                     (holding ?o)
                     (actor-at ?o)
                     (exists (?e - entity) (and (actor-at ?e) (placed-at ?o ?e)))))
    :effect (and (in-state ?o opened)))
  (:action usetool
    :parameters (?t - physobj)
    :precondition (holding ?t)
    :effect (and (in-state ?t used)))
  (:action dig
    :parameters ()
    :precondition (on-ground)
    :effect (and (forall (?e - entity) (when (actor-at ?e) (and (dug-at ?e)))))))
