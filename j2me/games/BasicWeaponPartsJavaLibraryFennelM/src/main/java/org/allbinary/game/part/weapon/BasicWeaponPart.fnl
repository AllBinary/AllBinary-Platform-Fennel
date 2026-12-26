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
(var BasicWeaponPart {})
(tset package.loaded "org.allbinary.game.part.weapon.BasicWeaponPart" BasicWeaponPart)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(var NoScoreable (java_lazy "org.allbinary.game.score.NoScoreable"))
(var ScoreableInterface (java_lazy "org.allbinary.game.score.ScoreableInterface"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var SalvoInterface (require "org.allbinary.game.part.weapon.SalvoInterface"))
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
(set BasicWeaponPart.__index BasicWeaponPart)
(set BasicWeaponPart.className "BasicWeaponPart")
(set BasicWeaponPart.javaClassName "org.allbinary.game.part.weapon.BasicWeaponPart")
(set BasicWeaponPart.java_implements " PartInterface SalvoInterface ")
(do
  (set BasicWeaponPart.java_interfaces (fn []
      [PartInterface SalvoInterface])))
(fn BasicWeaponPart._init_fields [self]
  (set self.animationInterface_pBasicWeaponPart (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (set self.ownerLayerInterface_pBasicWeaponPart AllBinaryLayer.NULL_ALLBINARY_LAYER)
  (set self.weaponProperties_pBasicWeaponPart WeaponProperties.NULL_WEAPON_PROPERTIES)
  (set self.scoreableInterface_pBasicWeaponPart (NoScoreable.getInstance))
  (set self.relativeRelationship RelativeRelationship.NULL_RELATIVE_RELATIONSHIP))
(fn BasicWeaponPart.createBasicWeaponPart [animationInterface]
  (BasicWeaponPart.new animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP))
(fn BasicWeaponPart._jinit [self animationInterface sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
  (BasicWeaponPart._init_fields self)
  (self:init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
  (self:setAnimationInterface animationInterface)
  self)
(fn BasicWeaponPart.new [...]
  (var self (setmetatable {} BasicWeaponPart))
  (BasicWeaponPart._jinit self ...)
  self)
(fn BasicWeaponPart.init [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
  (self:setOwnerLayerInterface sourceLayerInterface)
  (self:setWeaponProperties weaponProperties)
  (set self.scoreableInterface_pBasicWeaponPart scoreableInterface)
  (set self.relativeRelationship relativeRelationship))
(fn BasicWeaponPart.process [self allbinaryLayerManager angle otherAngle]
  (self:processScore allbinaryLayerManager angle otherAngle (self:getWeaponProperties) self.scoreableInterface_pBasicWeaponPart)
  (values))
(fn BasicWeaponPart.processScore [self allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface]
  (error ((. (require "java.lang.Exception") "new") (. (CommonStrings.getInstance) "NOT_IMPLEMENTED")) 0)
  (values))
(fn BasicWeaponPart.getOwnerLayerInterface [self]
  self.ownerLayerInterface_pBasicWeaponPart)
(fn BasicWeaponPart.setOwnerLayerInterface [self ownerLayerInterface]
  (set self.ownerLayerInterface_pBasicWeaponPart ownerLayerInterface))
(fn BasicWeaponPart.getAnimationInterface [self]
  self.animationInterface_pBasicWeaponPart)
(fn BasicWeaponPart.setAnimationInterface [self animationInterface]
  (set self.animationInterface_pBasicWeaponPart animationInterface))
(fn BasicWeaponPart.paint [self graphics]
  (var viewPosition (: (self:getOwnerLayerInterface) "getViewPosition"))
  (var viewX (viewPosition:getX))
  (var viewY (viewPosition:getY))
  (self.animationInterface_pBasicWeaponPart:paintXY graphics viewX viewY)
  (values))
(fn BasicWeaponPart.paintThreed [self graphics] nil)
(fn BasicWeaponPart.getWeaponProperties [self]
  self.weaponProperties_pBasicWeaponPart)
(fn BasicWeaponPart.setWeaponProperties [self weaponProperties]
  (set self.weaponProperties_pBasicWeaponPart weaponProperties))
(set BasicWeaponPart.NULL_BASIC_WEAPON_PART (BasicWeaponPart.createBasicWeaponPart (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0)))
BasicWeaponPart

