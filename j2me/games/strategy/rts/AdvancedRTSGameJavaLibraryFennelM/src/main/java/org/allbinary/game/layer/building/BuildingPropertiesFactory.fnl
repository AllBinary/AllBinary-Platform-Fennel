;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer.building
(var BuildingPropertiesFactory {})
(tset package.loaded "org.allbinary.game.layer.building.BuildingPropertiesFactory" BuildingPropertiesFactory)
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
(var DamageFloaters (java_lazy "org.allbinary.game.combat.damage.DamageFloaters"))
(var PtsDamageFloaters (java_lazy "org.allbinary.game.combat.damage.PtsDamageFloaters"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var HealthBar (java_lazy "org.allbinary.game.health.HealthBar"))
(var HealthBarTwodAnimation (java_lazy "org.allbinary.game.health.HealthBarTwodAnimation"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BuildingLayer (java_lazy "org.allbinary.game.layer.building.BuildingLayer"))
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
(set BuildingPropertiesFactory.__index BuildingPropertiesFactory)
(set BuildingPropertiesFactory.className "BuildingPropertiesFactory")
(set BuildingPropertiesFactory.javaClassName "org.allbinary.game.layer.building.BuildingPropertiesFactory")
(fn BuildingPropertiesFactory._init_fields [self]
  (set self.damageFloatersPaintableInterface (NullPaintable.getInstance)))
(fn BuildingPropertiesFactory._jinit [self]
  (BuildingPropertiesFactory._init_fields self)
  self)
(fn BuildingPropertiesFactory.new []
  (BuildingPropertiesFactory._jinit (setmetatable {} BuildingPropertiesFactory)))
(fn BuildingPropertiesFactory.getInstance []
  BuildingPropertiesFactory.instance_f)
(fn BuildingPropertiesFactory.getEfficiencyPerLevel [self buildingLayer]
  (- (band (+ (+ (java_idiv 10000 (buildingLayer:getMaxLevel)) (java_irem 10000 (buildingLayer:getMaxLevel))) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn BuildingPropertiesFactory.getDamageFloaters [self buildingLayer]
  (var damageFloaters (DamageFloaters.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "DAMAGE_FLOATERS"))
    (do
      (set damageFloaters (PtsDamageFloaters.new buildingLayer))
      (set self.damageFloatersPaintableInterface damageFloaters))
    (do
      (set damageFloaters (DamageFloaters.new))))
  damageFloaters)
(fn BuildingPropertiesFactory.getHealthBar [self buildingLayer]
  (var healthBar (NullPaintable.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "HEALTH_BARS"))
    (do
      (set healthBar (HealthBar.new buildingLayer (buildingLayer:getHealthInterface) (HealthBarTwodAnimation.new buildingLayer (. (BasicHudFactory.getInstance) "BOTTOMLEFT")) (- 1)))))
  healthBar)
(fn BuildingPropertiesFactory.getHashtable [self]
  (: (StdUtil.getInstance) "createHashtable"))
(fn BuildingPropertiesFactory.getTrackingEvent [self buildingLayer]
  (TrackingEvent.new buildingLayer))
(set BuildingPropertiesFactory.instance_f (BuildingPropertiesFactory.new))
BuildingPropertiesFactory

