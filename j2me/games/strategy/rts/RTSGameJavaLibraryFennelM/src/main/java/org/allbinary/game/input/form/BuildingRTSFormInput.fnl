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
;; package org.allbinary.game.input.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BuildingRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.BuildingRTSFormInput" BuildingRTSFormInput)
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
(var RTSPlayerGameInput (java_lazy "org.allbinary.game.input.RTSPlayerGameInput"))
(var DemoLockedWithCostLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface"))
(var GeographicMapCellPositionAreaBase (java_lazy "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var LayerInterfaceFactoryImageItem (java_lazy "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var BuildingSound (java_lazy "org.allbinary.media.audio.BuildingSound"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var LockedFeatureNotificationUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil"))
(var LockedUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedUtil"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var DropCellPositionHistory (java_lazy "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"))
(var RaceTrackGeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory"))
(var RTSFormInput (require "org.allbinary.game.input.form.RTSFormInput"))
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
(set BuildingRTSFormInput.__index BuildingRTSFormInput)
(set BuildingRTSFormInput.className "BuildingRTSFormInput")
(set BuildingRTSFormInput.javaClassName "org.allbinary.game.input.form.BuildingRTSFormInput")
(setmetatable BuildingRTSFormInput {"__index" RTSFormInput})
(fn BuildingRTSFormInput._init_fields [self]
  (if (= self.isUnitProducer_pBuildingRTSFormInput nil)
    (do
      (set self.isUnitProducer_pBuildingRTSFormInput false)))
  (if (= self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.spotTakenGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.spotTakenGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.noMoneyGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.noMoneyGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.buildingGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.buildingGameNotificationEvent_pBuildingRTSFormInput nil)))
  (if (= self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput nil)
    (do
      (set self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput nil)))
  (set self.dropCellPositionHistory_pBuildingRTSFormInput (DropCellPositionHistory.getInstance)))
(fn BuildingRTSFormInput._jinit [self groupInterface isUnitProducer]
  (java_super_init RTSFormInput self groupInterface)
  (BuildingRTSFormInput._init_fields self)
  (set self.isUnitProducer_pBuildingRTSFormInput isUnitProducer)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "BUILD_ON_PATH") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.spotTakenGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "SPOT_TAKEN") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "SELECT_BUILD_SPOT") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "ROAD_COLLISION") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.noMoneyGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "BUILDING_COLLISION") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "STRUCTURE_TO_CLOSE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.buildingGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "BUILDING") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "MAP_EDGE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn BuildingRTSFormInput.new [...]
  (var self (setmetatable {} BuildingRTSFormInput))
  (BuildingRTSFormInput._jinit self ...)
  self)
(fn BuildingRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.spotTakenGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.noMoneyGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.buildingGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload BuildingRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn BuildingRTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex]
  ((java_super RTSFormInput "process" 1) self layerManager)
  (self:buildFromMotionInput rtsPlayerLayerInterface layerManager item itemIndex)
  (values))
(do
  (java_overload BuildingRTSFormInput "processGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
(fn BuildingRTSFormInput.isPositionBlocked [self]
  (self.dropCellPositionHistory_pBuildingRTSFormInput:isCellPositionWithDrop (self:getSelectedGeographicCellPosition)))
(java_overload BuildingRTSFormInput "isPositionBlocked" 0 nil "")
(fn BuildingRTSFormInput.isDemoLocked [self item]
  (var factoryItem item)
  (var layerInterfaceFactoryInterface (factoryItem:getLayerInterfaceFactoryInterface))
  (if (and (: (LockedUtil.getInstance) "isLocked") (layerInterfaceFactoryInterface:isDemoLocked))
    (do
      true)
    (do
      false)))
(do
  (java_overload BuildingRTSFormInput "isDemoLocked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
(fn BuildingRTSFormInput.buildFromMotionInput [self rtsPlayerLayerInterface layerManager item itemIndex]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF commonStrings.START self "buildFromMotionInput")
  (if (rawequal layerManager nil)
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (var geographicMapCompositeInterface layerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (if (self:isDemoLocked item)
    (do
      (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
      (: (LockedFeatureNotificationUtil.getInstance) "fireWithColor" (geographicMapInterface:getForegroundBasicColor))
      (values))
    (do
      (var geographicMapCellPosition (self:getSelectedGeographicCellPosition))
      (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (do
          (if (not (pick-values 1 (self:isPositionBlocked)))
            (do
              (var geographicMapCellType (geographicMapInterface:getCellTypeAt geographicMapCellPosition))
              (var raceTrackGeographicMapCellTypeFactory (geographicMapInterface:getGeographicMapCellTypeFactory))
              (if (not (pick-values 1 (raceTrackGeographicMapCellTypeFactory:isPath geographicMapCellType)))
                (do
                  (if (rawequal (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)) (CollidableDestroyableDamageableLayer.getNullInstance))
                    (do
                      (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (self:getInstance layerManager item geographicMapCellPosition)))
                    (do
                      (var positionedLayer (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)))
                      (var cellPoint (geographicMapCellPosition:getPoint))
                      (positionedLayer:setPosition (cellPoint:getX) (cellPoint:getY) (cellPoint:getZ))
                      (positionedLayer.geographicMapCellPositionAreaBase:update geographicMapInterface)))
                  (var rtsLayer (. self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1)))
                  (self:attemptBuild rtsPlayerLayerInterface layerManager rtsLayer itemIndex))
                (do
                  (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
                  (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                    (do
                      (: (GameNotificationEventHandler.getInstance) "fireEvent" self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput))))))
            (do
              (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
              (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                (do
                  (: (GameNotificationEventHandler.getInstance) "fireEvent" self.spotTakenGameNotificationEvent_pBuildingRTSFormInput))))))
        (do
          (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
          (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput))))))))
(do
  (java_overload BuildingRTSFormInput "buildFromMotionInput" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "ABCustomItem"))) (= (type java_a4) "number"))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
(fn BuildingRTSFormInput.attemptBuild [self rtsPlayerLayerInterface layerManager layerInterface itemIndex]
  (var jf_ret_51 false)
  (var jf_val_51 nil)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Layer: ") "append" (: (StringUtil.getInstance) "toString" layerInterface))) self "attemptBuild")
  (var geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
  (var occupyList (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
  (if (not (pick-values 1 (self:isBuildAttemptValid rtsPlayerLayerInterface layerInterface)))
    (do
      false)
    (do
      (var geographicMapCellType nil)
      (for [index (- (occupyList:size) 1) 0 (- 1) &until jf_ret_51]
        (var geographicMapCompositeInterface layerManager)
        (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
        (set geographicMapCellType (geographicMapInterface:getCellTypeAt (occupyList:get index)))
        (var raceTrackGeographicMapCellTypeFactory (geographicMapInterface:getGeographicMapCellTypeFactory))
        (if (raceTrackGeographicMapCellTypeFactory:isPath geographicMapCellType)
          (do
            (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
            (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput)))
            (set jf_ret_51 true) (set jf_val_51 false))))
      (if jf_ret_51 jf_val_51
        (do
        (var cost (layerInterface:getCost))
        (var capital (rtsPlayerLayerInterface:getCapital))
        (var stringBuffer (StringMaker.new))
        (stringBuffer:append "Trying to Build: ")
        (stringBuffer:append (layerInterface:getName))
        (stringBuffer:append " for: $")
        (stringBuffer:appendint cost)
        (stringBuffer:append " with ")
        (stringBuffer:appendint (capital:getTotalMoney))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "attemptBuild")
        (if (<= cost (capital:getTotalMoney))
          (do
            (layerInterface:construct rtsPlayerLayerInterface)
            (tset self.newUnconstructedRTSLayerInterfaceArray (+ itemIndex 1) (CollidableDestroyableDamageableLayer.getNullInstance))
            (capital:removeMoney cost)
            (self:add rtsPlayerLayerInterface layerManager layerInterface)
            true)
          (do
            (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
            (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent_pBuildingRTSFormInput)))
            false)))))))
(do
  (java_overload BuildingRTSFormInput "attemptBuild" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "RTSLayer"))) (= (type java_a4) "number"))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer,INT:"))
(fn BuildingRTSFormInput.isBuildAttemptValid [self rtsPlayerLayerInterface layerInterface]
  (var geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
  (var occupyList (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
  (if (self.dropCellPositionHistory_pBuildingRTSFormInput:anyCellPositionWithDrop occupyList)
    (do
      (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
      (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
        (do
          (: (GameNotificationEventHandler.getInstance) "fireEvent" self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput)))
      false)
    (do
      (if (and self.isUnitProducer_pBuildingRTSFormInput (self.dropCellPositionHistory_pBuildingRTSFormInput:anyCellPositionWithDrop (geographicMapCellPositionArea:getSurroundingGeographicMapCellPositionList)))
        (do
          (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
          (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput)))
          false)
        (do
          (if (self:isSurroundingCellsOffMap layerInterface)
            (do
              (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
              (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
                (do
                  (: (GameNotificationEventHandler.getInstance) "fireEvent" self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput)))
              false)
            (do
              true)))))))
(do
  (java_overload BuildingRTSFormInput "isBuildAttemptValid" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "RTSLayer")))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:RTSLayer"))
(fn BuildingRTSFormInput.add [self rtsPlayerLayerInterface layerManager layerInterface]
  (var geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
  (var occupyList (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
  (self.dropCellPositionHistory_pBuildingRTSFormInput:addAll occupyList layerInterface)
  (var rtsPlayerGameInput (rtsPlayerLayerInterface:getPlayerGameInput))
  (rtsPlayerGameInput:setSelectedRTSLayer layerInterface (self:getSelectedGeographicCellPosition))
  (layerManager:append layerInterface)
  (rtsPlayerLayerInterface:add (BuildingSound.getInstance))
  (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
    (do
      (: (GameNotificationEventHandler.getInstance) "fireEvent" self.buildingGameNotificationEvent_pBuildingRTSFormInput))))
(do
  (java_overload BuildingRTSFormInput "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSPlayerLayerInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayerManager"))) (or (= java_a3 nil) (java_is java_a3 "RTSLayer")))) "ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer"))
(fn BuildingRTSFormInput.isSurroundingCellsOffMap [self layerInterface]
  (var geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
  (var occupyList (geographicMapCellPositionArea:getOccupyingGeographicMapCellPositionList))
  (var surroundList (geographicMapCellPositionArea:getSurroundingGeographicMapCellPositionList))
  (var occupySize (occupyList:size))
  (var surroundSize (surroundList:size))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "occupySize: ")
  (stringBuffer:appendint occupySize)
  (stringBuffer:append " surroundSize: ")
  (stringBuffer:appendint surroundSize)
  (stringBuffer:append " surroundList: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" surroundList))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "isSurroundingCellsOffMap")
  (var isSurroundOffMap false)
  (if (and (rawequal occupySize 1) (not (rawequal surroundSize 8)))
    (do
      (set isSurroundOffMap true)) (and (rawequal occupySize 4) (not (rawequal surroundSize 12)))
    (do
      (set isSurroundOffMap true)))
  (if (or (rawequal occupySize 0) isSurroundOffMap)
    (do
      true)
    (do
      false)))
(do
  (java_overload BuildingRTSFormInput "isSurroundingCellsOffMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer")))) "ClassOrInterfaceType:RTSLayer"))
BuildingRTSFormInput

