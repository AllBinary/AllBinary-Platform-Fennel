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
;; package org.allbinary.game.layer.weapon
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WeaponLayer {})
(tset package.loaded "org.allbinary.game.layer.weapon.WeaponLayer" WeaponLayer)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var CollidableBaseBehavior (java_lazy "org.allbinary.game.collision.CollidableBaseBehavior"))
(var DestroyedLayerProcessor (java_lazy "org.allbinary.game.combat.destroy.DestroyedLayerProcessor"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var GameConfigurationUtil (java_lazy "org.allbinary.game.configuration.GameConfigurationUtil"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var MultiPlayerGameLayer (require "org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer"))
(var RemoteInfo (java_lazy "org.allbinary.game.multiplayer.layer.RemoteInfo"))
(var NoScoreable (java_lazy "org.allbinary.game.score.NoScoreable"))
(var ScoreableInterface (java_lazy "org.allbinary.game.score.ScoreableInterface"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var Movement (java_lazy "org.allbinary.physics.movement.Movement"))
(var ViewPosition (java_lazy "org.allbinary.view.ViewPosition"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var CollidableWeaponBehavior (java_lazy "org.allbinary.game.layer.weapon.CollidableWeaponBehavior"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set WeaponLayer.__index WeaponLayer)
(set WeaponLayer.className "WeaponLayer")
(set WeaponLayer.javaClassName "org.allbinary.game.layer.weapon.WeaponLayer")
(setmetatable WeaponLayer {"__index" MultiPlayerGameLayer})
(set WeaponLayer.java_implements " TickableInterface ")
(do
  (set WeaponLayer.java_interfaces (fn []
      [TickableInterface])))
(fn WeaponLayer._init_fields [self]
  (set self.animationInterface_pWeaponLayer (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (if (= self.initAnimationInterface nil)
    (do
      (set self.initAnimationInterface nil)))
  (if (= self.destroyedAnimationInterface_pWeaponLayer nil)
    (do
      (set self.destroyedAnimationInterface_pWeaponLayer nil)))
  (set self.sourceLayerInterface_pWeaponLayer AllBinaryLayer.NULL_ALLBINARY_LAYER)
  (if (= self.totalDamage nil)
    (do
      (set self.totalDamage 0)))
  (if (= self.initDamage_pWeaponLayer nil)
    (do
      (set self.initDamage_pWeaponLayer 0)))
  (set self.destroyed_pWeaponLayer true)
  (set self.scoreableInterface (NoScoreable.getInstance))
  (if (= self.movement_pWeaponLayer nil)
    (do
      (set self.movement_pWeaponLayer nil)))
  (set self.weaponProperties_pWeaponLayer WeaponProperties.NULL_WEAPON_PROPERTIES)
  (if (= self.multiPlayerType_pWeaponLayer nil)
    (do
      (set self.multiPlayerType_pWeaponLayer 0)))
  (set self.collidableWeaponBehavior_pWeaponLayer (CollidableWeaponBehavior.getNullInstance)))
(fn WeaponLayer._jinit [self name remoteInfo multiPlayerType movement animationInterface destroyedAnimationInterface rectangle viewPosition]
  (java_super_init MultiPlayerGameLayer self remoteInfo (. (BasicGroupFactory.getInstance) "NONE_ARRAY") name rectangle viewPosition)
  (WeaponLayer._init_fields self)
  (set self.initAnimationInterface animationInterface)
  (self:setAnimationInterface animationInterface)
  (set self.destroyedAnimationInterface_pWeaponLayer destroyedAnimationInterface)
  (set self.movement_pWeaponLayer movement)
  (set self.multiPlayerType_pWeaponLayer multiPlayerType)
  self)
(fn WeaponLayer.new [...]
  (var self (setmetatable {} WeaponLayer))
  (WeaponLayer._jinit self ...)
  self)
(fn WeaponLayer.setCollidableInferface [self collidableInferface]
  ((java_super MultiPlayerGameLayer "setCollidableInferface" 1) self collidableInferface)
  (set self.collidableWeaponBehavior_pWeaponLayer (self:getCollidableInferface)))
(do
  (java_overload WeaponLayer "setCollidableInferface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableBaseBehavior")))) "ClassOrInterfaceType:CollidableBaseBehavior"))
(fn WeaponLayer.initXYZ [self x y z]
  (set self.x x)
  (set self.y y)
  (set self.z z))
(do
  (java_overload WeaponLayer "initXYZ" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn WeaponLayer.init [self sourceLayerInterface angle otherAngle weaponProperties scoreable]
  (self:setWeaponPropertiesP weaponProperties)
  (self:setReadyForExplosion false)
  (self:setAnimationInterface (self:getInitAnimationInterfaceP))
  (self:setOwnerLayerInterface sourceLayerInterface)
  (self.collidableWeaponBehavior_pWeaponLayer:init sourceLayerInterface)
  (self:setGroupInterfaces)
  (if (not (rawequal scoreable nil))
    (do
      (set self.scoreableInterface scoreable)))
  (set self.totalDamage 0)
  (set self.initDamage_pWeaponLayer (weaponProperties:getDamage))
  (self:setDestroyed false)
  (self.movement_pWeaponLayer:init (weaponProperties:getSpeed) angle otherAngle)
  (values))
(do
  (java_overload WeaponLayer "init" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (or (= java_a4 nil) (java_is java_a4 "WeaponProperties"))) (or (= java_a5 nil) (java_is java_a5 "ScoreableInterface")))) "ClassOrInterfaceType:AllBinaryLayer,INT:,INT:,ClassOrInterfaceType:WeaponProperties,ClassOrInterfaceType:ScoreableInterface"))
(fn WeaponLayer.setGroupInterfaces [self]
  (var basicGroupFactory (BasicGroupFactory.getInstance))
  (if (rawequal (. (self.sourceLayerInterface_pWeaponLayer:getGroupInterface) 1) basicGroupFactory.ENEMY)
    (do
      (self:setGroupInterface basicGroupFactory.ENEMY_ARRAY))
    (do
      (self:setGroupInterface (self.sourceLayerInterface_pWeaponLayer:getGroupInterface)))))
(java_overload WeaponLayer "setGroupInterfaces" 0 nil "")
(fn WeaponLayer.processTick [self allBinaryLayerManager]
  (if (and (self:isExhausted) (not (pick-values 1 (self:isDestroyed))))
    (do
      (if (self:isReadyForExplosion)
        (do
          (var indexedAnimationInterface (self:getAnimationInterface))
          (var currentFrame (indexedAnimationInterface:getFrame))
          (if (< currentFrame (- (band (+ (- (indexedAnimationInterface:getAnimationSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (do
              (indexedAnimationInterface:nextFrame))
            (do
              (self:setDestroyed true))))
        (do
          (var collidableWeaponBehavior (self:getCollidableInferface))
          (if (collidableWeaponBehavior:isCollided)
            (do
              (self:setAnimationInterface self.destroyedAnimationInterface_pWeaponLayer)
              (: (self:getMovement) "stop")
              (self:setReadyForExplosion true))
            (do
              (self:setDestroyed true)))))))
  (self.movement_pWeaponLayer:process self)
  (set self.totalDamage (- (band (+ (+ self.totalDamage (pick-values 1 (self.weaponProperties_pWeaponLayer:getDissipation))) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload WeaponLayer "processTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn WeaponLayer.isDestroyed [self]
  self.destroyed_pWeaponLayer)
(java_overload WeaponLayer "isDestroyed" 0 nil "")
(fn WeaponLayer.damage [self damage damageType]
  (set self.totalDamage (- (band (+ (+ self.totalDamage (* damage damage)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload WeaponLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn WeaponLayer.givePoints [self total]
  (self.scoreableInterface:addPoints (- (band (+ (* (: (GameConfigurationUtil.getInstance) "getCompetitionValue") total) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload WeaponLayer "givePoints" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn WeaponLayer.isExhausted [self]
  (if (or (> self.totalDamage (self:getInitDamage)) (< self.totalDamage 0))
    (do
      true)
    (do
      false)))
(java_overload WeaponLayer "isExhausted" 0 nil "")
(fn WeaponLayer.getDamage [self damageType]
  (if (not (pick-values 1 (self:isExhausted)))
    (do
      (var total (- (band (+ (- (self:getInitDamage) self.totalDamage) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self:givePoints total)
      total)
    (do
      0)))
(do
  (java_overload WeaponLayer "getDamage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn WeaponLayer.setDestroyed [self destroyed]
  (set self.destroyed_pWeaponLayer destroyed)
  (if (self:isDestroyed)
    (do
      (set self.scoreableInterface (NoScoreable.getInstance))
      (: (DestroyedLayerProcessor.getInstance) "add" self))))
(do
  (java_overload WeaponLayer "setDestroyed" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn WeaponLayer.getInitDamage [self]
  self.initDamage_pWeaponLayer)
(java_overload WeaponLayer "getInitDamage" 0 nil "")
(fn WeaponLayer.setAnimationInterface [self animationInterface]
  (set self.animationInterface_pWeaponLayer animationInterface))
(do
  (java_overload WeaponLayer "setAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Animation")))) "ClassOrInterfaceType:Animation"))
(fn WeaponLayer.getAnimationInterface [self]
  self.animationInterface_pWeaponLayer)
(java_overload WeaponLayer "getAnimationInterface" 0 nil "")
(fn WeaponLayer.getInitAnimationInterfaceP [self]
  self.initAnimationInterface)
(java_overload WeaponLayer "getInitAnimationInterfaceP" 0 nil "")
(fn WeaponLayer.setInitAnimationInterfaceP [self initAnimationInterface]
  (set self.initAnimationInterface initAnimationInterface))
(do
  (java_overload WeaponLayer "setInitAnimationInterfaceP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Animation")))) "ClassOrInterfaceType:Animation"))
(fn WeaponLayer.getDestroyedAnimationInterface [self]
  self.destroyedAnimationInterface_pWeaponLayer)
(java_overload WeaponLayer "getDestroyedAnimationInterface" 0 nil "")
(fn WeaponLayer.getOwnerLayerInterface [self]
  self.sourceLayerInterface_pWeaponLayer)
(java_overload WeaponLayer "getOwnerLayerInterface" 0 nil "")
(fn WeaponLayer.setOwnerLayerInterface [self sourceLayerInterface]
  (set self.sourceLayerInterface_pWeaponLayer sourceLayerInterface))
(do
  (java_overload WeaponLayer "setOwnerLayerInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer")))) "ClassOrInterfaceType:AllBinaryLayer"))
(fn WeaponLayer.paint [self graphics]
  (var viewPosition (self:getViewPosition))
  (self.animationInterface_pWeaponLayer:paintXY graphics (- (band (+ (- (viewPosition:getX) (self:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (viewPosition:getY) (self:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload WeaponLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn WeaponLayer.paintThreed [self graphics]
  (var viewPosition (self:getViewPosition))
  (self.animationInterface_pWeaponLayer:paintThreedXYZ graphics (- (band (+ (- (viewPosition:getX) (self:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (viewPosition:getY) (self:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (viewPosition:getZ) (self:getHalfDepth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload WeaponLayer "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn WeaponLayer.getMovement [self]
  self.movement_pWeaponLayer)
(java_overload WeaponLayer "getMovement" 0 nil "")
(fn WeaponLayer.setMovement [self movement]
  (set self.movement_pWeaponLayer movement))
(do
  (java_overload WeaponLayer "setMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Movement")))) "ClassOrInterfaceType:Movement"))
(fn WeaponLayer.getType [self]
  (WeaponLayer.getStaticType))
(java_overload WeaponLayer "getType" 0 nil "")
(fn WeaponLayer.getStaticType []
  0)
(fn WeaponLayer.getMultiPlayerType [self]
  self.multiPlayerType_pWeaponLayer)
(java_overload WeaponLayer "getMultiPlayerType" 0 nil "")
(fn WeaponLayer.setWeaponPropertiesP [self weaponProperties]
  (set self.weaponProperties_pWeaponLayer weaponProperties))
(do
  (java_overload WeaponLayer "setWeaponPropertiesP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WeaponProperties")))) "ClassOrInterfaceType:WeaponProperties"))
(fn WeaponLayer.getWeaponPropertiesP [self]
  self.weaponProperties_pWeaponLayer)
(java_overload WeaponLayer "getWeaponPropertiesP" 0 nil "")
(fn WeaponLayer.implmentsTickableInterface [self]
  true)
(java_overload WeaponLayer "implmentsTickableInterface" 0 nil "")
(tset WeaponLayer "set" (fn [self gl]
  (: self.initAnimationInterface "set" gl)
  (values)))
(do
  (java_overload WeaponLayer "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL")))) "ClassOrInterfaceType:GL"))
WeaponLayer

