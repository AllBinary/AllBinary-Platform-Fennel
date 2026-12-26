;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.layer.unit
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CollidableUnitBehavior {})
(tset package.loaded "org.allbinary.game.layer.unit.CollidableUnitBehavior" CollidableUnitBehavior)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var SteeringVisitor (require "org.allbinary.game.layer.SteeringVisitor"))
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var CollidableRTSBehavior (require "org.allbinary.game.layer.CollidableRTSBehavior"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var TiledLayerUtil (java_lazy "org.allbinary.game.layer.TiledLayerUtil"))
(var LayerPartialCellPositionsUtil (java_lazy "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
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
(set CollidableUnitBehavior.__index CollidableUnitBehavior)
(set CollidableUnitBehavior.className "CollidableUnitBehavior")
(set CollidableUnitBehavior.javaClassName "org.allbinary.game.layer.unit.CollidableUnitBehavior")
(setmetatable CollidableUnitBehavior {"__index" CollidableRTSBehavior})
(var SimpleSteeringVisitor {})
(set SimpleSteeringVisitor.__index SimpleSteeringVisitor)
(set SimpleSteeringVisitor.className "SimpleSteeringVisitor")
(set SimpleSteeringVisitor.javaClassName "org.allbinary.game.layer.unit.CollidableUnitBehavior$SimpleSteeringVisitor")
(setmetatable SimpleSteeringVisitor {"__index" SteeringVisitor})
(set CollidableUnitBehavior.SimpleSteeringVisitor SimpleSteeringVisitor)
(fn SimpleSteeringVisitor._jinit [self]
  (java_super_init SteeringVisitor self)
  self)
(fn SimpleSteeringVisitor.new []
  (SimpleSteeringVisitor._jinit (setmetatable {} SimpleSteeringVisitor)))
(fn SimpleSteeringVisitor.newEnclosed [outer]
  (SimpleSteeringVisitor._jinit (setmetatable {"__javaOuter" outer} SimpleSteeringVisitor)))
(fn SimpleSteeringVisitor.visit [self anyType]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var ownerLayer anyType)
      (if (> (: (self:getList) "size") 0)
        (do
          (var allbinaryLayer (: (self:getList) "get" 0))
          (var clear (self.__javaOuter:steer ownerLayer allbinaryLayer))
          (if clear
            (do
              (: (self:getList) "clear")
              (do
                (values "__jreturn" (. (NullUtil.getInstance) "NULL_OBJECT"))))
            (do
              (do
                (values "__jreturn" (. (BooleanFactory.getInstance) "TRUE"))))))
        (do
          (do
            (values "__jreturn" (. (NullUtil.getInstance) "NULL_OBJECT"))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION self "visit" e)
          (set jf_ret_36 true) (set jf_val_36 (. (NullUtil.getInstance) "NULL_OBJECT"))))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload SimpleSteeringVisitor "visit" 1 nil "ClassOrInterfaceType:Any")
(fn CollidableUnitBehavior._init_fields [self]
  (set self.layerPartialCellPositionsUtil_pCollidableUnitBehavior (LayerPartialCellPositionsUtil.getInstance))
  (set self.simpleSteeringVisitor_pCollidableUnitBehavior (SimpleSteeringVisitor.newEnclosed self)))
(fn CollidableUnitBehavior._jinit [self collidable]
  (java_super_init CollidableRTSBehavior self collidable)
  (CollidableUnitBehavior._init_fields self)
  self)
(fn CollidableUnitBehavior.new [...]
  (var self (setmetatable {} CollidableUnitBehavior))
  (CollidableUnitBehavior._jinit self ...)
  self)
(fn CollidableUnitBehavior.collideNone [self ownerLayer collidableInterfaceCompositeInterface]
  (self:chase ownerLayer collidableInterfaceCompositeInterface)
  (var rtsLayer collidableInterfaceCompositeInterface)
  (if (rawequal (rtsLayer:getType) (UnitLayer.getStaticType))
    (do
      (self:collideUnit ownerLayer rtsLayer))))
(do
  (java_overload CollidableUnitBehavior "collideNone" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "CollidableCompositeLayer")))) "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer"))
(fn CollidableUnitBehavior.steer [self ownerLayer collidableInterfaceCompositeInterface]
  (var ownerUnitLayer ownerLayer)
  (var unitLayer collidableInterfaceCompositeInterface)
  (var angleInfo2 (: (unitLayer:getRotationAnimationInterface) "getAngleInfoP"))
  (var angleInfo (: (ownerUnitLayer:getRotationAnimationInterface) "getAngleInfoP"))
  (var angle (- (angleInfo:getAngle) (angleInfo2:getAngle)))
  (if (or (< angle 90) (> angle 270))
    (do
      true) (or (>= angle 90) (<= angle 270))
    (do
      (: (ownerUnitLayer:getGameKeyEventList) "add" (: (GameKeyEventFactory.getInstance) "getInstanceForKey" ownerUnitLayer Canvas.RIGHT))
      false)
    (do
      (error ((. (require "java.lang.Exception") "new") "Error") 0)
      (values))))
(do
  (java_overload CollidableUnitBehavior "steer" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "CollidableCompositeLayer")))) "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer"))
(fn CollidableUnitBehavior.chase [self ownerLayer collidableInterfaceCompositeInterface]
  (var rtsLayer collidableInterfaceCompositeInterface)
  (if (rawequal (rtsLayer:getType) (UnitLayer.getStaticType))
    (do
      (if (not (pick-values 1 (: (self.simpleSteeringVisitor_pCollidableUnitBehavior:getList) "contains" collidableInterfaceCompositeInterface)))
        (do
          (: (self.simpleSteeringVisitor_pCollidableUnitBehavior:getList) "add" collidableInterfaceCompositeInterface)))
      (var ownerUnitLayer ownerLayer)
      (var list_jf (: (ownerUnitLayer:getUnitWaypointBehavior) "getSteeringVisitorList"))
      (if (not (pick-values 1 (list_jf:contains self.simpleSteeringVisitor_pCollidableUnitBehavior)))
        (do
          (list_jf:add self.simpleSteeringVisitor_pCollidableUnitBehavior))))))
(do
  (java_overload CollidableUnitBehavior "chase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "CollidableCompositeLayer")))) "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer"))
(fn CollidableUnitBehavior.collideUnit [self ownerLayer unitLayer]
  (var ownerUnitLayer ownerLayer)
  (var partialPositionList (UnitLayer.getPartialpositionlist))
  (var geographicMapCompositeInterface ownerUnitLayer.allBinaryGameLayerManagerP)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var basicGeographicMap geographicMapInterface)
  (var dropCellPositionHistory (DropCellPositionHistory.getInstance))
  (var tiledLayerUtil (TiledLayerUtil.getInstance))
  (var tiledLayer (basicGeographicMap:getAllBinaryTiledLayer))
  (if (and (< (ownerLayer:getXP) (unitLayer:getXP)) (> (ownerLayer:getX2) (unitLayer:getXP)))
    (do
      (var diff (- (band (+ (+ (ownerLayer:getWidth) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.layerPartialCellPositionsUtil_pCollidableUnitBehavior:getAllDXY basicGeographicMap ownerLayer (- (band (+ (- diff) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 partialPositionList)
      (if (not (pick-values 1 (dropCellPositionHistory:anyCellPositionWithDrop partialPositionList)))
        (do
          (var x (- (band (+ (- (unitLayer:getXP) diff) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var y (ownerLayer:getYP))
          (set x (tiledLayerUtil:keepOnMapX tiledLayer x (ownerLayer:getWidth)))
          (set y (tiledLayerUtil:keepOnMapY tiledLayer y (ownerLayer:getHeight)))
          (ownerLayer:setPosition x y (ownerLayer:getZP))))
      (self.layerPartialCellPositionsUtil_pCollidableUnitBehavior:getAllDXY basicGeographicMap unitLayer diff 0 partialPositionList)
      (if (not (pick-values 1 (dropCellPositionHistory:anyCellPositionWithDrop partialPositionList)))
        (do
          (var x (- (band (+ (+ (unitLayer:getXP) diff) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var y (unitLayer:getYP))
          (set x (tiledLayerUtil:keepOnMapX tiledLayer x (unitLayer:getWidth)))
          (set y (tiledLayerUtil:keepOnMapY tiledLayer y (unitLayer:getHeight)))
          (unitLayer:setPosition x y (unitLayer:getZP))))))
  (if (and (< (ownerLayer:getYP) (unitLayer:getYP)) (> (ownerLayer:getY2) (unitLayer:getYP)))
    (do
      (var diff (- (band (+ (+ (ownerLayer:getHeight) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.layerPartialCellPositionsUtil_pCollidableUnitBehavior:getAllDXY basicGeographicMap ownerLayer 0 (- (band (+ (- diff) 0x80000000) 0xFFFFFFFF) 0x80000000) partialPositionList)
      (if (not (pick-values 1 (dropCellPositionHistory:anyCellPositionWithDrop partialPositionList)))
        (do
          (var x (ownerLayer:getXP))
          (var y (- (band (+ (- (unitLayer:getYP) diff) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set x (tiledLayerUtil:keepOnMapX tiledLayer x (ownerLayer:getWidth)))
          (set y (tiledLayerUtil:keepOnMapY tiledLayer y (ownerLayer:getHeight)))
          (ownerLayer:setPosition x y (ownerLayer:getZP))))
      (self.layerPartialCellPositionsUtil_pCollidableUnitBehavior:getAllDXY basicGeographicMap unitLayer 0 diff partialPositionList)
      (if (not (pick-values 1 (dropCellPositionHistory:anyCellPositionWithDrop partialPositionList)))
        (do
          (var x (unitLayer:getXP))
          (var y (- (band (+ (+ (unitLayer:getYP) diff) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set x (tiledLayerUtil:keepOnMapX tiledLayer x (unitLayer:getWidth)))
          (set y (tiledLayerUtil:keepOnMapY tiledLayer y (unitLayer:getHeight)))
          (unitLayer:setPosition x y (unitLayer:getZP)))))))
(do
  (java_overload CollidableUnitBehavior "collideUnit" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableCompositeLayer"))) (or (= java_a2 nil) (java_is java_a2 "UnitLayer")))) "ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:UnitLayer"))
CollidableUnitBehavior

