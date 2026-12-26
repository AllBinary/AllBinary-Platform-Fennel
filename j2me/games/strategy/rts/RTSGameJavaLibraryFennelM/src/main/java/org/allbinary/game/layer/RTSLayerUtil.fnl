;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer
(var RTSLayerUtil {})
(tset package.loaded "org.allbinary.game.layer.RTSLayerUtil" RTSLayerUtil)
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
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BaseRaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var FakeLayerManager (java_lazy "org.allbinary.game.layer.FakeLayerManager"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set RTSLayerUtil.__index RTSLayerUtil)
(set RTSLayerUtil.className "RTSLayerUtil")
(set RTSLayerUtil.javaClassName "org.allbinary.game.layer.RTSLayerUtil")
(fn RTSLayerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.groupCommonFactory_pRTSLayerUtil (GroupCommonFactory.getInstance))
  (set self.MAX_RELOAD_TIME_pRTSLayerUtil (java_ldiv (. (require "java.lang.Integer") "MAX_VALUE") 100000)))
(fn RTSLayerUtil._jinit [self]
  (RTSLayerUtil._init_fields self)
  self)
(fn RTSLayerUtil.new []
  (RTSLayerUtil._jinit (setmetatable {} RTSLayerUtil)))
(fn RTSLayerUtil.getInstance []
  RTSLayerUtil.instance_f)
(fn RTSLayerUtil.createWeaponProperties [self weaponProperties currentLevel lastLevel]
  (var reloadTime (weaponProperties:getReloadTime))
  (if (> lastLevel currentLevel)
    (do
      (set reloadTime (+ reloadTime 50))) (< lastLevel currentLevel)
    (do
      (set reloadTime (- reloadTime 50))))
  (var newWeaponProperties (WeaponProperties.new reloadTime (weaponProperties:getTargetingTime) (: (weaponProperties:getSpeed) "getUnscaled") (- (band (+ (* (java_idiv (weaponProperties:getDamage) lastLevel) currentLevel) 0x80000000) 0xFFFFFFFF) 0x80000000) (weaponProperties:getDissipation)))
  newWeaponProperties)
(fn RTSLayerUtil.downgrade [self rtsLayer]
  (rtsLayer:setLevel (- (band (+ (- (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (do
    (var index size)
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set partInterface (. partInterfaceArray (+ index 1)))
      (partInterface:setWeaponProperties (self:createWeaponProperties (partInterface:getWeaponProperties) (rtsLayer:getLevel) (- (band (+ (+ (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  (rtsLayer:select)
  (values))
(fn RTSLayerUtil.upgrade [self rtsLayer]
  (rtsLayer:setLevel (- (band (+ (+ (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (do
    (var index size)
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set partInterface (. partInterfaceArray (+ index 1)))
      (partInterface:setWeaponProperties (self:createWeaponProperties (partInterface:getWeaponProperties) (rtsLayer:getLevel) (- (band (+ (- (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  (rtsLayer:select)
  (values))
(fn RTSLayerUtil.getCostExponential [self cost]
  (pick-values 1 (java_ldiv (* (* cost cost) cost) (* cost 1000))))
(fn RTSLayerUtil.getWeaponPropertiesCost [self weaponProperties]
  (var cost (+ (- (band (+ (+ (weaponProperties:getDamage) (weaponProperties:getRange)) 0x80000000) 0xFFFFFFFF) 0x80000000) (pick-values 1 (java_lsar (pick-values 1 (java_ldiv self.MAX_RELOAD_TIME_pRTSLayerUtil (weaponProperties:getReloadTime))) 1))))
  (set cost (self:getCostExponential cost))
  (- (band (+ cost 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn RTSLayerUtil.getCost [self rtsLayer]
  (var total 0)
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (var weaponProperties nil)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set total (- (band (+ (+ total (pick-values 1 (self:getWeaponPropertiesCost weaponProperties))) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  total)
(fn RTSLayerUtil.getDowngradeCost [self rtsLayer]
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var downgradeCost 0)
  (var partInterface nil)
  (var weaponProperties nil)
  (var downgradeWeaponCost 0)
  (var currentWeaponCost 0)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set downgradeWeaponCost (self:getWeaponPropertiesCost (self:createWeaponProperties weaponProperties (- (band (+ (- (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (rtsLayer:getLevel))))
    (set currentWeaponCost (self:getWeaponPropertiesCost weaponProperties))
    (set downgradeCost (- (band (+ (+ downgradeCost (- currentWeaponCost downgradeWeaponCost)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set downgradeCost (java_idiv (- (band (+ (* downgradeCost 9) 0x80000000) 0xFFFFFFFF) 0x80000000) 10))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Total Cost: ") "appendint" downgradeCost)) self "getDowngradeCost")
  downgradeCost)
(fn RTSLayerUtil.getUpgradeCost [self rtsLayer]
  (var upgradeCost 0)
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (var weaponProperties nil)
  (var upgradedWeaponCost 0)
  (var currentWeaponCost 0)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set upgradedWeaponCost (self:getWeaponPropertiesCost (self:createWeaponProperties weaponProperties (- (band (+ (+ (rtsLayer:getLevel) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (rtsLayer:getLevel))))
    (set currentWeaponCost (self:getWeaponPropertiesCost weaponProperties))
    (set upgradeCost (- (band (+ (+ upgradeCost (- upgradedWeaponCost currentWeaponCost)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Total Cost: ") "appendint" upgradeCost)) self "getUpgradeCost")
  upgradeCost)
(fn RTSLayerUtil.destroyAndClear [self list_jf]
  (var rtsLayer nil)
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (set rtsLayer (list_jf:get index))
    (rtsLayer:setDestroyed true))
  (list_jf:clear)
  (values))
(fn RTSLayerUtil.createFakeRTSLayerHashtable [self baseRaceTrackGeographicMap]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (var layerManager (FakeLayerManager.new GameInfo.NONE))
  (layerManager:setGeographicMapInterface [baseRaceTrackGeographicMap])
  (hashtable:put AllBinaryGameLayerManager.ID layerManager)
  (hashtable:put (. (DirectionFactory.getInstance) "NAME") (. (DirectionFactory.getInstance) "LEFT"))
  (hashtable:put self.groupCommonFactory_pRTSLayerUtil.ID (. (BasicGroupFactory.getInstance) "NONE_ARRAY"))
  hashtable)
(set RTSLayerUtil.instance_f (RTSLayerUtil.new))
RTSLayerUtil

