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
;; package org.allbinary.game.layer.special
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CollidableDestroyableDamageableLayer {})
(tset package.loaded "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer" CollidableDestroyableDamageableLayer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CollidableNeverCollideBehaviorFactory (java_lazy "org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory"))
(var DamageableInterface (java_lazy "org.allbinary.game.combat.damage.DamageableInterface"))
(var DestroyableInterface (java_lazy "org.allbinary.game.combat.destroy.DestroyableInterface"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var CollidableCompositeLayer (require "org.allbinary.game.layer.CollidableCompositeLayer"))
(var PickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
(var PickupBehavior (java_lazy "org.allbinary.game.layer.pickup.PickupBehavior"))
(var PickupCompositeInterface (java_lazy "org.allbinary.game.layer.pickup.PickupCompositeInterface"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(var PartInterfaceUtil (java_lazy "org.allbinary.game.part.PartInterfaceUtil"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var SpecialGameInputInterface (require "org.allbinary.game.layer.special.SpecialGameInputInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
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
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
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
(set CollidableDestroyableDamageableLayer.__index CollidableDestroyableDamageableLayer)
(set CollidableDestroyableDamageableLayer.className "CollidableDestroyableDamageableLayer")
(set CollidableDestroyableDamageableLayer.javaClassName "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
(setmetatable CollidableDestroyableDamageableLayer {"__index" CollidableCompositeLayer})
(set CollidableDestroyableDamageableLayer.java_implements " DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface ")
(do
  (set CollidableDestroyableDamageableLayer.java_interfaces (fn []
      [DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface])))
(fn CollidableDestroyableDamageableLayer._init_fields [self]
  (if (= self.groupInterface_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.groupInterface_pCollidableDestroyableDamageableLayer nil)))
  (if (= self.readyForExplosion_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.readyForExplosion_pCollidableDestroyableDamageableLayer false)))
  (if (= self.initWidth_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.initWidth_pCollidableDestroyableDamageableLayer 0)))
  (if (= self.initHeight_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.initHeight_pCollidableDestroyableDamageableLayer 0)))
  (if (= self.initX_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.initX_pCollidableDestroyableDamageableLayer 0)))
  (if (= self.initY_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.initY_pCollidableDestroyableDamageableLayer 0)))
  (if (= self.initZ_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.initZ_pCollidableDestroyableDamageableLayer 0)))
  (set self.partInterfaceArrayP (PartInterfaceUtil.getZeroArray))
  (if (= self.pickupBehavior_pCollidableDestroyableDamageableLayer nil)
    (do
      (set self.pickupBehavior_pCollidableDestroyableDamageableLayer nil)))
  (set self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance))
  (set self.isDraggable false)
  (set self.isDragged false)
  (set self.isDropped false))
(fn CollidableDestroyableDamageableLayer.getNullInstance []
  (if (rawequal CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (CollidableDestroyableDamageableLayer.new (. (BasicGroupFactory.getInstance) "NONE_ARRAY") (. (StringUtil.getInstance) "EMPTY_STRING") RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION))))
  CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)
(fn CollidableDestroyableDamageableLayer._jinit [self groupInterface name layerInfo viewPosition]
  (java_super_init CollidableCompositeLayer self name layerInfo viewPosition (CollidableNeverCollideBehaviorFactory.getInstance))
  (CollidableDestroyableDamageableLayer._init_fields self)
  (set self.initWidth_pCollidableDestroyableDamageableLayer (layerInfo:getWidth))
  (set self.initHeight_pCollidableDestroyableDamageableLayer (layerInfo:getHeight))
  (set self.groupInterface_pCollidableDestroyableDamageableLayer groupInterface)
  (set self.pickupBehavior_pCollidableDestroyableDamageableLayer (PickupBehavior.getNullInstance))
  self)
(fn CollidableDestroyableDamageableLayer.new [...]
  (var self (setmetatable {} CollidableDestroyableDamageableLayer))
  (CollidableDestroyableDamageableLayer._jinit self ...)
  self)
(fn CollidableDestroyableDamageableLayer.initPosition [self]
  (self:setPosition self.initX_pCollidableDestroyableDamageableLayer self.initY_pCollidableDestroyableDamageableLayer self.initZ_pCollidableDestroyableDamageableLayer)
  (values))
(java_overload CollidableDestroyableDamageableLayer "initPosition" 0 nil "")
(fn CollidableDestroyableDamageableLayer.initPositionXYZ [self x y z]
  (set self.initX_pCollidableDestroyableDamageableLayer x)
  (set self.initY_pCollidableDestroyableDamageableLayer y)
  (set self.initZ_pCollidableDestroyableDamageableLayer z))
(do
  (java_overload CollidableDestroyableDamageableLayer "initPositionXYZ" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn CollidableDestroyableDamageableLayer.paint [self graphics]
  ((java_super CollidableCompositeLayer "paint" 1) self graphics)
  (values))
(do
  (java_overload CollidableDestroyableDamageableLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CollidableDestroyableDamageableLayer.damage [self damage damageType]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload CollidableDestroyableDamageableLayer "damage" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn CollidableDestroyableDamageableLayer.getDamage [self damageType]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload CollidableDestroyableDamageableLayer "getDamage" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CollidableDestroyableDamageableLayer.isDestroyed [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload CollidableDestroyableDamageableLayer "isDestroyed" 0 nil "")
(fn CollidableDestroyableDamageableLayer.getGroupInterface [self]
  self.groupInterface_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getGroupInterface" 0 nil "")
(fn CollidableDestroyableDamageableLayer.setGroupInterface [self teamInterface]
  (set self.groupInterface_pCollidableDestroyableDamageableLayer teamInterface))
(do
  (java_overload CollidableDestroyableDamageableLayer "setGroupInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:Group"))
(fn CollidableDestroyableDamageableLayer.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (set self.allBinaryGameLayerManagerP allBinaryGameLayerManager)
  (if (rawequal self.allBinaryGameLayerManagerP nil)
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0))))
(do
  (java_overload CollidableDestroyableDamageableLayer "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn CollidableDestroyableDamageableLayer.isReadyForExplosion [self]
  self.readyForExplosion_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "isReadyForExplosion" 0 nil "")
(fn CollidableDestroyableDamageableLayer.setReadyForExplosion [self isReadyForExplosion]
  (set self.readyForExplosion_pCollidableDestroyableDamageableLayer isReadyForExplosion))
(do
  (java_overload CollidableDestroyableDamageableLayer "setReadyForExplosion" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn CollidableDestroyableDamageableLayer.getInitWidth [self]
  self.initWidth_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getInitWidth" 0 nil "")
(fn CollidableDestroyableDamageableLayer.getInitHeight [self]
  self.initHeight_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getInitHeight" 0 nil "")
(fn CollidableDestroyableDamageableLayer.getInitX [self]
  self.initX_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getInitX" 0 nil "")
(fn CollidableDestroyableDamageableLayer.getInitY [self]
  self.initY_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getInitY" 0 nil "")
(fn CollidableDestroyableDamageableLayer.up [self] nil)
(java_overload CollidableDestroyableDamageableLayer "up" 0 nil "")
(fn CollidableDestroyableDamageableLayer.down [self] nil)
(java_overload CollidableDestroyableDamageableLayer "down" 0 nil "")
(fn CollidableDestroyableDamageableLayer.right [self] nil)
(java_overload CollidableDestroyableDamageableLayer "right" 0 nil "")
(fn CollidableDestroyableDamageableLayer.left [self] nil)
(java_overload CollidableDestroyableDamageableLayer "left" 0 nil "")
(fn CollidableDestroyableDamageableLayer.strafeLeft [self] nil)
(java_overload CollidableDestroyableDamageableLayer "strafeLeft" 0 nil "")
(fn CollidableDestroyableDamageableLayer.strafeRight [self] nil)
(java_overload CollidableDestroyableDamageableLayer "strafeRight" 0 nil "")
(fn CollidableDestroyableDamageableLayer.fire [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "fire" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.special1 [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "special1" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.special2 [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "special2" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.special3 [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "special3" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.special4 [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "special4" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.special5 [self layerManager gameKeyEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "special5" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent"))
(fn CollidableDestroyableDamageableLayer.upAnalog [self yAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "upAnalog" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CollidableDestroyableDamageableLayer.downAnalog [self yAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "downAnalog" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CollidableDestroyableDamageableLayer.rightAnalog [self xAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "rightAnalog" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CollidableDestroyableDamageableLayer.leftAnalog [self xAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "leftAnalog" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CollidableDestroyableDamageableLayer.rightTrigger [self layerManager gameKeyEvent xAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "rightTrigger" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent,INT:"))
(fn CollidableDestroyableDamageableLayer.leftTrigger [self layerManager gameKeyEvent xAnalogValue] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "leftTrigger" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent,INT:"))
(fn CollidableDestroyableDamageableLayer.onDestroyed [self destroyedEvent] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "onDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DestroyedEvent")))) "ClassOrInterfaceType:DestroyedEvent"))
(fn CollidableDestroyableDamageableLayer.getPickupBehavior [self]
  self.pickupBehavior_pCollidableDestroyableDamageableLayer)
(java_overload CollidableDestroyableDamageableLayer "getPickupBehavior" 0 nil "")
(fn CollidableDestroyableDamageableLayer.setPickupBehavior [self pickupBehavior]
  (set self.pickupBehavior_pCollidableDestroyableDamageableLayer pickupBehavior))
(do
  (java_overload CollidableDestroyableDamageableLayer "setPickupBehavior" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PickupBehavior")))) "ClassOrInterfaceType:PickupBehavior"))
(fn CollidableDestroyableDamageableLayer.addPart [self pickedUpLayerInterfaceFactoryInterface] nil)
(do
  (java_overload CollidableDestroyableDamageableLayer "addPart" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PickedUpLayerInterfaceFactoryInterface")))) "ClassOrInterfaceType:PickedUpLayerInterfaceFactoryInterface"))
(fn CollidableDestroyableDamageableLayer.setPartInterfaceArray [self partInterfaceArray]
  (set self.partInterfaceArrayP partInterfaceArray))
(do
  (java_overload CollidableDestroyableDamageableLayer "setPartInterfaceArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:PartInterface"))
(fn CollidableDestroyableDamageableLayer.getPartInterfaceArray [self]
  self.partInterfaceArrayP)
(java_overload CollidableDestroyableDamageableLayer "getPartInterfaceArray" 0 nil "")
(fn CollidableDestroyableDamageableLayer.toStringAppend [self stringBuffer]
  (var commonSeps (CommonSeps.getInstance))
  (var positionStrings (PositionStrings.getInstance))
  ((java_super CollidableCompositeLayer "toStringAppend" 1) self stringBuffer)
  (stringBuffer:append commonSeps.NEW_LINE)
  (var groupInterfaceArray (self:getGroupInterface))
  (var size (or groupInterfaceArray.n (length groupInterfaceArray)))
  (for [index 0 (- size 1)]
    (stringBuffer:append ((. (require "allbinary_java") "to_string") (. groupInterfaceArray (+ index 1))))
    (stringBuffer:append commonSeps.COMMA))
  (var pickupBehavior (self:getPickupBehavior))
  (if (not (rawequal pickupBehavior nil))
    (do
      (stringBuffer:append commonSeps.NEW_LINE)
      (stringBuffer:append ((. (require "allbinary_java") "to_string") pickupBehavior))))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append CollidableDestroyableDamageableLayer.READYFOREXPLOSION)
  (stringBuffer:appendboolean self.readyForExplosion_pCollidableDestroyableDamageableLayer)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.commonStrings.INIT)
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.X_LABEL)
  (stringBuffer:appendint self.initX_pCollidableDestroyableDamageableLayer)
  (stringBuffer:append positionStrings.Y_LABEL)
  (stringBuffer:appendint self.initX_pCollidableDestroyableDamageableLayer)
  (stringBuffer:append positionStrings.Z_LABEL)
  (stringBuffer:appendint self.initZ_pCollidableDestroyableDamageableLayer)
  (values))
(do
  (java_overload CollidableDestroyableDamageableLayer "toStringAppend" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StringMaker")))) "ClassOrInterfaceType:StringMaker"))
(fn CollidableDestroyableDamageableLayer.toString [self]
  (var stringBuffer (StringMaker.new))
  (self:toStringAppend stringBuffer)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload CollidableDestroyableDamageableLayer "toString" 0 nil "")
(do
  (set CollidableDestroyableDamageableLayer.__tostring (fn [self]
      (self:toString))))
(set CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (. (NullUtil.getInstance) "NULL_OBJECT"))
(set CollidableDestroyableDamageableLayer.READYFOREXPLOSION "ReadyForExplosion: ")
CollidableDestroyableDamageableLayer

