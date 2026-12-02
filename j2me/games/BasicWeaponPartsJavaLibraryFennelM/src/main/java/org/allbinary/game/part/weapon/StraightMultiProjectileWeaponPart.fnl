;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.part.weapon
(var StraightMultiProjectileWeaponPart {})
(tset package.loaded "org.allbinary.game.part.weapon.StraightMultiProjectileWeaponPart" StraightMultiProjectileWeaponPart)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var WeaponLayer (java_lazy "org.allbinary.game.layer.weapon.WeaponLayer"))
(var WeaponLayerCircularPool (java_lazy "org.allbinary.game.layer.weapon.WeaponLayerCircularPool"))
(var NoScoreable (java_lazy "org.allbinary.game.score.NoScoreable"))
(var ScoreableInterface (java_lazy "org.allbinary.game.score.ScoreableInterface"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var NoDecimalTrigTable (java_lazy "org.allbinary.math.NoDecimalTrigTable"))
(var BasicWeaponPart (require "org.allbinary.game.part.weapon.BasicWeaponPart"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set StraightMultiProjectileWeaponPart.__index StraightMultiProjectileWeaponPart)
(set StraightMultiProjectileWeaponPart.className "StraightMultiProjectileWeaponPart")
(set StraightMultiProjectileWeaponPart.javaClassName "org.allbinary.game.part.weapon.StraightMultiProjectileWeaponPart")
(setmetatable StraightMultiProjectileWeaponPart {"__index" BasicWeaponPart})
(fn StraightMultiProjectileWeaponPart._init_fields [self]
  (if (= self.weaponLayerCircularStaticPool nil)
    (do
      (set self.weaponLayerCircularStaticPool nil)))
  (if (= self.total nil)
    (do
      (set self.total 0)))
  (set self.noDecimalTrigTable (NoDecimalTrigTable.getInstance)))
(fn StraightMultiProjectileWeaponPart.createStraightMultiProjectileWeaponPart [animationInterface weaponLayerCircularStaticPool]
  (StraightMultiProjectileWeaponPart.new animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER weaponLayerCircularStaticPool 2 WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP))
(fn StraightMultiProjectileWeaponPart._jinit [self animationInterface sourceLayerInterface weaponLayerCircularStaticPool total weaponProperties scoreableInterface relativeRelationship]
  (java_super_init BasicWeaponPart self animationInterface sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
  (StraightMultiProjectileWeaponPart._init_fields self)
  (set self.total total)
  (set self.weaponLayerCircularStaticPool weaponLayerCircularStaticPool)
  self)
(fn StraightMultiProjectileWeaponPart.new [...]
  (var self (setmetatable {} StraightMultiProjectileWeaponPart))
  (StraightMultiProjectileWeaponPart._jinit self ...)
  self)
(fn StraightMultiProjectileWeaponPart.processScore [self allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface]
  (var sourceLayerInterface (self:getOwnerLayerInterface))
  (var reducedWidth (/ (* (sourceLayerInterface:getWidth) 8) 10))
  (var halfWidth (// reducedWidth (lshift 1 1)))
  (var x (self.relativeRelationship:getX))
  (var y (self.relativeRelationship:getY))
  (var sine 0)
  (var beamX 0)
  (var cosine 0)
  (var beamY 0)
  (var weaponLayer nil)
  (var increment (java_idiv reducedWidth (- self.total 1)))
  (var next (- halfWidth))
  (for [index 0 (- self.total 1)]
    (set sine (java_int (* next (self.noDecimalTrigTable:sin angle))))
    (set beamX (java_int (/ sine self.noDecimalTrigTable.SCALE)))
    (set cosine (java_int (* next (self.noDecimalTrigTable:cos angle))))
    (set beamY (- (java_int (/ cosine self.noDecimalTrigTable.SCALE))))
    (set weaponLayer (self.weaponLayerCircularStaticPool:getInstanceWeaponLayer sourceLayerInterface (+ x beamX) (+ y beamY) 0 angle otherAngle weaponProperties scoreableInterface))
    (allbinaryLayerManager:append weaponLayer)
    (set next (+ next increment))))
(do
  (java_overload StraightMultiProjectileWeaponPart "processScore" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "WeaponProperties"))) (or (= java_a5 nil) (java_is java_a5 "ScoreableInterface"))))))
StraightMultiProjectileWeaponPart

