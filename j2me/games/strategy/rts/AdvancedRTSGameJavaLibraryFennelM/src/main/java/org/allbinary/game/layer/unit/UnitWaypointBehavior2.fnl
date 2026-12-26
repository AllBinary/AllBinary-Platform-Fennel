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
(var UnitWaypointBehavior2 {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitWaypointBehavior2" UnitWaypointBehavior2)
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
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var SteeringVisitor (require "org.allbinary.game.layer.SteeringVisitor"))
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var MultipassWaypointPathRunnable (java_lazy "org.allbinary.game.layer.MultipassWaypointPathRunnable"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var WaypointPathRunnable (java_lazy "org.allbinary.game.layer.WaypointPathRunnable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var WaypointPathRunnableBase (java_lazy "org.allbinary.game.layer.WaypointPathRunnableBase"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var WaypointBase (java_lazy "org.allbinary.game.layer.waypoint.WaypointBase"))
(var TrackingEventHandler (java_lazy "org.allbinary.game.tracking.TrackingEventHandler"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var LayerDistanceUtil (java_lazy "org.allbinary.math.LayerDistanceUtil"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var PathFindingThreadPool (java_lazy "org.allbinary.thread.PathFindingThreadPool"))
(var ThreadPool (java_lazy "org.allbinary.thread.ThreadPool"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var UnitWaypointBehavior (require "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
(var UnitWaypointStrings (java_lazy "org.allbinary.game.layer.unit.UnitWaypointStrings"))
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
(set UnitWaypointBehavior2.__index UnitWaypointBehavior2)
(set UnitWaypointBehavior2.className "UnitWaypointBehavior2")
(set UnitWaypointBehavior2.javaClassName "org.allbinary.game.layer.unit.UnitWaypointBehavior2")
(setmetatable UnitWaypointBehavior2 {"__index" UnitWaypointBehavior})
(var BuildingSteeringVisitor {})
(set BuildingSteeringVisitor.__index BuildingSteeringVisitor)
(set BuildingSteeringVisitor.className "BuildingSteeringVisitor")
(set BuildingSteeringVisitor.javaClassName "org.allbinary.game.layer.unit.UnitWaypointBehavior2$BuildingSteeringVisitor")
(setmetatable BuildingSteeringVisitor {"__index" SteeringVisitor})
(set UnitWaypointBehavior2.BuildingSteeringVisitor BuildingSteeringVisitor)
(fn BuildingSteeringVisitor._init_fields [self]
  (set self.positionList_pBuildingSteeringVisitor (BasicArrayListD.new)))
(fn BuildingSteeringVisitor._jinit [self]
  (java_super_init SteeringVisitor self)
  (BuildingSteeringVisitor._init_fields self)
  self)
(fn BuildingSteeringVisitor.new []
  (BuildingSteeringVisitor._jinit (setmetatable {} BuildingSteeringVisitor)))
(fn BuildingSteeringVisitor.newEnclosed [outer]
  (BuildingSteeringVisitor._jinit (setmetatable {"__javaOuter" outer} BuildingSteeringVisitor)))
(fn BuildingSteeringVisitor.visit [self anyType]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (> (: (self:getList) "size") 0)
        (do
          (var allbinaryLayer (: (self:getList) "get" 0))
          (var cellPosition (: (self:getPositionList) "get" 0))
          (var clear (self.__javaOuter:buildingChase allbinaryLayer cellPosition))
          (if clear
            (do
              (: (self:getList) "clear")
              (self.positionList_pBuildingSteeringVisitor:clear)
              (do
                (values "__jreturn" (. (NullUtil.getInstance) "NULL_OBJECT"))))
            (do
              (do
                (values "__jreturn" (. (BooleanFactory.getInstance) "FALSE"))))))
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
          (set jf_ret_39 true) (set jf_val_39 (. (NullUtil.getInstance) "NULL_OBJECT"))))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload BuildingSteeringVisitor "visit" 1 nil "ClassOrInterfaceType:Any")
(fn BuildingSteeringVisitor.getPositionList [self]
  self.positionList_pBuildingSteeringVisitor)
(java_overload BuildingSteeringVisitor "getPositionList" 0 nil "")
(fn UnitWaypointBehavior2._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.unitWaypointStrings_pUnitWaypointBehavior2 (UnitWaypointStrings.getInstance))
  (set self.basicColorFactory_pUnitWaypointBehavior2 (BasicColorFactory.getInstance))
  (set self.layerDistanceUtil_pUnitWaypointBehavior2 (LayerDistanceUtil.getInstance))
  (set self.pathFindingThreadPool_pUnitWaypointBehavior2 (PathFindingThreadPool.getInstance))
  (if (= self.progressTimeDelayHelper_pUnitWaypointBehavior2 nil)
    (do
      (set self.progressTimeDelayHelper_pUnitWaypointBehavior2 nil)))
  (if (= self.wanderPathsList_pUnitWaypointBehavior2 nil)
    (do
      (set self.wanderPathsList_pUnitWaypointBehavior2 nil)))
  (if (= self.waypointPathRunnable_pUnitWaypointBehavior2 nil)
    (do
      (set self.waypointPathRunnable_pUnitWaypointBehavior2 nil)))
  (set self.sensorRange_pUnitWaypointBehavior2 0)
  (set self.closeRange_pUnitWaypointBehavior2 0)
  (set self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (if (= self.waitingOnTargetPath_pUnitWaypointBehavior2 nil)
    (do
      (set self.waitingOnTargetPath_pUnitWaypointBehavior2 false)))
  (if (= self.waitingOnWaypointPath_pUnitWaypointBehavior2 nil)
    (do
      (set self.waitingOnWaypointPath_pUnitWaypointBehavior2 false)))
  (set self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 (CollidableDestroyableDamageableLayer.getNullInstance))
  (set self.buildingSteeringVisitor_pUnitWaypointBehavior2 (BuildingSteeringVisitor.newEnclosed self)))
(fn UnitWaypointBehavior2._jinit [self ownerAdvancedRTSGameLayer fakeWaypoint]
  (java_super_init UnitWaypointBehavior self ownerAdvancedRTSGameLayer fakeWaypoint)
  (UnitWaypointBehavior2._init_fields self)
  (set self.progressTimeDelayHelper_pUnitWaypointBehavior2 (TimeDelayHelper.new 5000))
  (set self.wanderPathsList_pUnitWaypointBehavior2 (BasicArrayListD.new))
  (var features (Features.getInstance))
  (set self.waypointPathRunnable_pUnitWaypointBehavior2 ((fn []
      (if (J2MEUtil.isHTML)
        (do
          (MultipassWaypointPathRunnable.new))
        (do
          (WaypointPathRunnable.new))))))
  self)
(fn UnitWaypointBehavior2.new [...]
  (var self (setmetatable {} UnitWaypointBehavior2))
  (UnitWaypointBehavior2._jinit self ...)
  self)
(fn UnitWaypointBehavior2.initRange [self weaponRange]
  ((java_super UnitWaypointBehavior "initRange" 1) self weaponRange)
  (set self.closeRange_pUnitWaypointBehavior2 weaponRange)
  (set self.sensorRange_pUnitWaypointBehavior2 (- (band (+ (* weaponRange 4) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:initRange self.associatedAdvancedRTSGameLayer self.closeRange_pUnitWaypointBehavior2 self.sensorRange_pUnitWaypointBehavior2)
  (values))
(do
  (java_overload UnitWaypointBehavior2 "initRange" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn UnitWaypointBehavior2.getNextUnvisitedPathGeographicMapCellPosition [self]
  self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
(java_overload UnitWaypointBehavior2 "getNextUnvisitedPathGeographicMapCellPosition" 0 nil "")
(fn UnitWaypointBehavior2.isRunning [self]
  (if (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)
    (do
      true)
    (do
      false)))
(java_overload UnitWaypointBehavior2 "isRunning" 0 nil "")
(fn UnitWaypointBehavior2.processTick [self allBinaryLayerManager]
  (var jf_ret_51 false)
  (var jf_val_51 nil)
  (if (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)
    (do
      (if (not (rawequal self.waypointPathsListP UnitWaypointBehavior2.runningWaypointPathList))
        (do
          (self.waypointPathRunnable_pUnitWaypointBehavior2:setRunning false)
          (if self.waitingOnTargetPath_pUnitWaypointBehavior2
            (do
              (self:setTargetPath)) self.waitingOnWaypointPath_pUnitWaypointBehavior2
            (do
              (self:setWaypointPath (self.waypointPathRunnable_pUnitWaypointBehavior2:getTargetLayer)))
            (do
              (error ((. (require "java.lang.Exception") "new") "Should not happen") 0))))
        (do
          (set jf_ret_51 true)))))
  (if jf_ret_51 jf_val_51
    (do
    (self:processTargetList)
    (if (not (pick-values 1 (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)))
      (do
        (self:processWaypoint)
        (if (not (pick-values 1 (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)))
          (do
            (self:processTargeting)
            (if (not (pick-values 1 (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)))
              (do
                (self:teleportIfNoProgress)
                (values))
              (do
                (values))))
          (do
            (values))))
      (do
        (values))))))
(do
  (java_overload UnitWaypointBehavior2 "processTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn UnitWaypointBehavior2.onEnemyMovement [self layerInterface]
  (var anotherTargetDistance (self.layerDistanceUtil_pUnitWaypointBehavior2:getDistance self.associatedAdvancedRTSGameLayer layerInterface))
  (if (rawequal layerInterface self.currentTargetLayerInterfaceP)
    (do
      (self:setCurrentTargetDistance anotherTargetDistance))
    (do
      (self:processPossibleTarget layerInterface anotherTargetDistance))))
(do
  (java_overload UnitWaypointBehavior2 "onEnemyMovement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer")))) "ClassOrInterfaceType:AdvancedRTSGameLayer"))
(fn UnitWaypointBehavior2.processPossibleTarget [self layerInterface anotherTargetDistance]
  (var isShorterThanCurrentTargetDistance (> (self:getCurrentTargetDistance) anotherTargetDistance))
  (var isCurrentTargetDestroyed (and (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))) (self.currentTargetLayerInterfaceP:isDestroyed)))
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processPossibleTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed)
  (if (and (and (self:isWaypointListEmptyOrOnlyTargets) (self:isInSensorRange layerInterface anotherTargetDistance)) (or isShorterThanCurrentTargetDistance isCurrentTargetDestroyed))
    (do
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processSetTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
      (self:setTarget layerInterface anotherTargetDistance)) (and (self:isCloseRange layerInterface anotherTargetDistance) (or isShorterThanCurrentTargetDistance isCurrentTargetDestroyed))
    (do
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processPossibleTargetCloser self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
      (self:setTarget layerInterface anotherTargetDistance))))
(do
  (java_overload UnitWaypointBehavior2 "processPossibleTarget" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:AdvancedRTSGameLayer,INT:"))
(fn UnitWaypointBehavior2.teleportIfNoProgress [self]
  (if (or (self:isTrackingWaypoint) (: (self.associatedAdvancedRTSGameLayer:getParentLayer) "isDestroyed"))
    (do
      (if (and (self.progressTimeDelayHelper_pUnitWaypointBehavior2:isTimeTNT) (not (rawequal self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
        (do
          (self.associatedAdvancedRTSGameLayer:teleportTo self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)))
      (if (: (self:getCompleteTimeDelayHelper) "isTimeTNT")
        (do
          (var geographicMapCellPosition (: (self.currentGeographicMapCellHistoryP:getTracked) "get" (- (band (+ (- (self.currentGeographicMapCellHistoryP:getSize) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (self.associatedAdvancedRTSGameLayer:teleportTo geographicMapCellPosition))))))
(java_overload UnitWaypointBehavior2 "teleportIfNoProgress" 0 nil "")
(fn UnitWaypointBehavior2.setTarget [self layerInterface anotherTargetDistance]
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:setTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
  (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.TARGET (. (BasicColorFactory.getInstance) "GREEN"))
  (self.associatedAdvancedRTSGameLayer:setLoad 0)
  (self:setCurrentTargetDistance anotherTargetDistance)
  (self:setCurrentTargetLayerInterface layerInterface)
  (self:setTrackingWaypoint false)
  (self.targetList:clear)
  (if (and (not (pick-values 1 (self:isCloseRange layerInterface anotherTargetDistance))) (self:canInsertWaypoint 0 self.currentTargetLayerInterfaceP))
    (do
      (var geographicMapCellPosition (self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition))
      (var pathFindingLayerInterface self.currentTargetLayerInterfaceP)
      (var waypoint (: (pathFindingLayerInterface:getWaypointBehavior) "getWaypoint"))
      (var list_jf (waypoint:getPathsListFromCacheOnly geographicMapCellPosition))
      (self:setWaypointPathsList list_jf)
      (if (rawequal self.waypointPathsListP nil)
        (do
          (set self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 self.currentTargetLayerInterfaceP)) (not (rawequal (self.waypointPathsListP:size) 0))
        (do
          (self:setTargetPath))))))
(do
  (java_overload UnitWaypointBehavior2 "setTarget" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:AdvancedRTSGameLayer,INT:"))
(fn UnitWaypointBehavior2.setTargetPath [self]
  (if (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (self.currentTargetLayerInterfaceP:isDestroyed)
        (do
          (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:setTargetPath self.associatedAdvancedRTSGameLayer)
          (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.KILL self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
          (self:clearTarget)
          (values))
        (do
          (if (rawequal self.currentTargetLayerInterfaceP (self.waypointPathRunnable_pUnitWaypointBehavior2:getTargetLayer))
            (do
              (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:setTargetPathIgnoreNewPath self.associatedAdvancedRTSGameLayer self)
              (self:insertWaypoint 0 self.currentTargetLayerInterfaceP)
              (self:setRandomGeographicMapCellHistory self.waypointPathsListP))))))
    (values)))
(java_overload UnitWaypointBehavior2 "setTargetPath" 0 nil "")
(fn UnitWaypointBehavior2.setGeographicMapCellHistoryPath [self geographicMapCellPositionBasicArrayList]
  (self:setCurrentPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  ((java_super UnitWaypointBehavior "setGeographicMapCellHistoryPath" 1) self geographicMapCellPositionBasicArrayList)
  (values))
(do
  (java_overload UnitWaypointBehavior2 "setGeographicMapCellHistoryPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn UnitWaypointBehavior2.processWaypoint [self]
  (var size (self.targetList:size))
  (if (> size 0)
    (do
      (var targetLayer (self.targetList:get 0))
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processWaypoint self.associatedAdvancedRTSGameLayer self targetLayer size)
      (if (targetLayer:isDestroyed)
        (do
          (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
          (self:removeWaypoint targetLayer self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED)
          (values))
        (do
          (var geographicMapCellPosition (self.associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition))
          (if (self:isTrackingWaypoint)
            (do
              (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processWaypointTracked self.associatedAdvancedRTSGameLayer self)
              (if (self:visitIfAtMidPoint geographicMapCellPosition)
                (do
                  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processWaypointTrackedVisit self.associatedAdvancedRTSGameLayer geographicMapCellPosition)))
              (if (and (self.currentGeographicMapCellHistoryP:isAllVisited2) (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))))
                (do
                  (var oldWaypointLayer self.currentTargetLayerInterfaceP)
                  (: (: (oldWaypointLayer:getWaypointBehavior) "getWaypoint") "visit" self.associatedAdvancedRTSGameLayer)
                  (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED_SHORT self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
                  (self:removeWaypoint self.currentTargetLayerInterfaceP self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED)))) (or (rawequal self.currentTargetLayerInterfaceP nil) self.waypointOverridesAttacking)
            (do
              (var list_jf (: (: (targetLayer:getWaypointBehavior) "getWaypoint") "getPathsListFromCacheOnly" geographicMapCellPosition))
              (self:setWaypointPathsList list_jf)
              (if (rawequal self.waypointPathsListP nil)
                (do
                  (set self.waitingOnWaypointPath_pUnitWaypointBehavior2 true)
                  (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
                  (self:runWaypointPathTask targetLayer)
                  (values))
                (do
                  (self:setWaypointPath targetLayer)
                  (values))))
            (values)))))
    (values)))
(java_overload UnitWaypointBehavior2 "processWaypoint" 0 nil "")
(fn UnitWaypointBehavior2.wander [self]
  (if (self.currentGeographicMapCellHistoryP:isAllVisited2)
    (do
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:wander self.associatedAdvancedRTSGameLayer)
      (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.WANDERING self.basicColorFactory_pUnitWaypointBehavior2.RED)
      (self.wanderPathsList_pUnitWaypointBehavior2:clear)
      (self.wanderPathsList_pUnitWaypointBehavior2:add (self.associatedAdvancedRTSGameLayer:getSurroundingGeographicMapCellPositionList))
      (self:setRandomGeographicMapCellHistory self.wanderPathsList_pUnitWaypointBehavior2)))
  (self:visitIfAtMidPoint (self:getCurrentPathGeographicMapCellPosition))
  (self:updateCurrentPathGeographicMapCellPosition)
  (self.associatedAdvancedRTSGameLayer:trackTo self.unitWaypointStrings_pUnitWaypointBehavior2.NEXT_PATH_NODE)
  (values))
(java_overload UnitWaypointBehavior2 "wander" 0 nil "")
(fn UnitWaypointBehavior2.visitIfAtMidPoint [self geographicMapCellPosition]
  (var jf_ret_70 false)
  (var jf_pack_70 nil)
  (var unitLayer self.associatedAdvancedRTSGameLayer)
  (if (and (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (rawequal self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 geographicMapCellPosition))
    (do
      (var point (geographicMapCellPosition:getMidPoint))
      (var afterNextPoint (self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2:getMidPoint))
      (var beyondMidPoint true)
      (if (rawequal (geographicMapCellPosition:getColumn) (self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2:getColumn))
        nil (< (point:getX) (afterNextPoint:getX))
        (do
          (if (< (- (band (+ (+ (unitLayer:getXP) (unitLayer:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getX))
            (do
              (set beyondMidPoint false))))
        (do
          (if (> (- (band (+ (+ (unitLayer:getXP) (unitLayer:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getX))
            (do
              (set beyondMidPoint false)))))
      (if (rawequal (geographicMapCellPosition:getRow) (self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2:getRow))
        nil (< (point:getY) (afterNextPoint:getY))
        (do
          (if (< (- (band (+ (+ (unitLayer:getYP) (unitLayer:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getY))
            (do
              (set beyondMidPoint false))))
        (do
          (if (> (- (band (+ (+ (unitLayer:getYP) (unitLayer:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) (point:getY))
            (do
              (set beyondMidPoint false)))))
      (if beyondMidPoint
        (do
          (set jf_ret_70 true) (set jf_pack_70 (table.pack (self.currentGeographicMapCellHistoryP:visit geographicMapCellPosition)))))))
  (if jf_ret_70 (if jf_pack_70 (table.unpack jf_pack_70 1 jf_pack_70.n))
    (do
    false)))
(do
  (java_overload UnitWaypointBehavior2 "visitIfAtMidPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GeographicMapCellPosition")))) "ClassOrInterfaceType:GeographicMapCellPosition"))
(fn UnitWaypointBehavior2.processTargetList [self]
  (set self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 (CollidableDestroyableDamageableLayer.getNullInstance))
  (for [index (- (: (self:getPossibleTargetList) "size") 1) 0 (- 1)]
    (var layerInterface (: (self:getPossibleTargetList) "get" index))
    (if (layerInterface:isDestroyed)
      (do
        (: (self:getPossibleTargetList) "remove" layerInterface))
      (do
        (self:onEnemyMovement layerInterface))))
  (if (not (rawequal self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (set self.waitingOnTargetPath_pUnitWaypointBehavior2 true)
      (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING_ABOUT_TARGET self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
      (self:runWaypointPathTask self.currentTargetLayerInterfaceP)))
  (: (self:getPossibleTargetList) "clear")
  (values))
(java_overload UnitWaypointBehavior2 "processTargetList" 0 nil "")
(fn UnitWaypointBehavior2.processTargeting [self]
  (if (and (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))) (or (self:isInSensorRange self.currentTargetLayerInterfaceP (self:getCurrentTargetDistance)) (self:isTrackingWaypoint)))
    (do
      (if (self.currentTargetLayerInterfaceP:isDestroyed)
        (do
          (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:targetDestroyed self.associatedAdvancedRTSGameLayer)
          (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.KILL self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
          (self:clearTarget)
          (values))
        (do
          (var dx 0)
          (var dy 0)
          (if (self:isTrackingWaypoint)
            (do
              (self:updateCurrentPathGeographicMapCellPosition)
              (var point (self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2:getMidPoint))
              (set dx (- (band (+ (- (+ (self.associatedAdvancedRTSGameLayer:getXP) (self.associatedAdvancedRTSGameLayer:getHalfWidth)) (point:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set dy (- (band (+ (- (+ (self.associatedAdvancedRTSGameLayer:getYP) (self.associatedAdvancedRTSGameLayer:getHalfHeight)) (point:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processTargeting self.associatedAdvancedRTSGameLayer dx dy))
            (do
              (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:processTargetingNonWayPoint self.associatedAdvancedRTSGameLayer dx dy)
              (set dx (- (band (+ (- (+ (self.associatedAdvancedRTSGameLayer:getXP) (self.associatedAdvancedRTSGameLayer:getHalfWidth)) (+ (self.currentTargetLayerInterfaceP:getXP) (self.currentTargetLayerInterfaceP:getHalfWidth))) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (set dy (- (band (+ (- (+ (self.associatedAdvancedRTSGameLayer:getYP) (self.associatedAdvancedRTSGameLayer:getHalfHeight)) (+ (self.currentTargetLayerInterfaceP:getYP) (self.currentTargetLayerInterfaceP:getHalfHeight))) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (self.associatedAdvancedRTSGameLayer:trackToDXY dx dy)
          (values))))
    (do
      (if (: (self.associatedAdvancedRTSGameLayer:getParentLayer) "isDestroyed")
        (do
          (self:wander))
        (do
          (if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
            (do
              (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.STOP self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)))
          (self.associatedAdvancedRTSGameLayer:allStop))))))
(java_overload UnitWaypointBehavior2 "processTargeting" 0 nil "")
(fn UnitWaypointBehavior2.updateCurrentPathGeographicMapCellPosition [self]
  (self:setLastPathGeographicMapCellPosition (self:getCurrentPathGeographicMapCellPosition))
  (self:setCurrentPathGeographicMapCellPosition self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
  (set self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 (self.currentGeographicMapCellHistoryP:getFirstUnvisited))
  (set self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 (self.currentGeographicMapCellHistoryP:getAfterIfNotLast self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2))
  (if (not (rawequal (self:getCurrentPathGeographicMapCellPosition) self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2))
    (do
      (self.progressTimeDelayHelper_pUnitWaypointBehavior2:setStartTimeTNT))))
(java_overload UnitWaypointBehavior2 "updateCurrentPathGeographicMapCellPosition" 0 nil "")
(fn UnitWaypointBehavior2.setWaypointPath [self waypointLayer]
  (if (not (rawequal (self.waypointPathsListP:size) 0))
    (do
      (self:setCurrentTargetLayerInterface waypointLayer)
      (var MAX (. (require "java.lang.Integer") "MAX_VALUE"))
      (self:setCurrentTargetDistance MAX)
      (self:setRandomGeographicMapCellHistory self.waypointPathsListP))
    (do
      (: (: (waypointLayer:getWaypointBehavior) "getWaypoint") "visit" self.associatedAdvancedRTSGameLayer)
      (: (self.associatedAdvancedRTSGameLayer:getCaptionAnimationHelper) "update" self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE_SHORT self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
      (self:removeWaypoint waypointLayer self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE))))
(do
  (java_overload UnitWaypointBehavior2 "setWaypointPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer")))) "ClassOrInterfaceType:AdvancedRTSGameLayer"))
(fn UnitWaypointBehavior2.runWaypointPathTask [self waypointLayer]
  (self:setWaypointPathsList UnitWaypointBehavior2.runningWaypointPathList)
  (if (self.waypointPathRunnable_pUnitWaypointBehavior2:isRunning)
    (do
      (error ((. (require "java.lang.Exception") "new") "Should never be running here") 0)))
  (self.waypointPathRunnable_pUnitWaypointBehavior2:setRunning true)
  (self.waypointPathRunnable_pUnitWaypointBehavior2:setUnitLayer self.associatedAdvancedRTSGameLayer)
  (self.waypointPathRunnable_pUnitWaypointBehavior2:setTargetLayer waypointLayer)
  (self.pathFindingThreadPool_pUnitWaypointBehavior2:runTask self.waypointPathRunnable_pUnitWaypointBehavior2)
  (values))
(do
  (java_overload UnitWaypointBehavior2 "runWaypointPathTask" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer")))) "ClassOrInterfaceType:AdvancedRTSGameLayer"))
(fn UnitWaypointBehavior2.removeWaypoint [self waypointLayer reason]
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:removeWaypoint self.associatedAdvancedRTSGameLayer self waypointLayer reason)
  (self.targetList:remove waypointLayer)
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:removeWaypointList self.associatedAdvancedRTSGameLayer self self.targetList)
  (if (rawequal self.currentTargetLayerInterfaceP waypointLayer)
    (do
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:removeWaypointClear self.associatedAdvancedRTSGameLayer)
      (self:clearTarget))))
(do
  (java_overload UnitWaypointBehavior2 "removeWaypoint" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))) (or (= java_a2 nil) (= (type java_a2) "string")))) "ClassOrInterfaceType:RTSLayer,ClassOrInterfaceType:String"))
(fn UnitWaypointBehavior2.clearTarget [self]
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:clearTarget self.associatedAdvancedRTSGameLayer)
  (self:setCurrentTargetLayerInterface (CollidableDestroyableDamageableLayer.getNullInstance))
  (self:setTrackingWaypoint false)
  (var MAX (. (require "java.lang.Integer") "MAX_VALUE"))
  (self:setCurrentTargetDistance MAX)
  (: (TrackingEventHandler.getInstance) "fireEvent" (self.associatedAdvancedRTSGameLayer:getTrackingEvent))
  (values))
(java_overload UnitWaypointBehavior2 "clearTarget" 0 nil "")
(fn UnitWaypointBehavior2.isWaypointListEmptyOrOnlyTargets [self]
  (var jf_ret_87 false)
  (var jf_val_87 nil)
  (var list_jf self.targetList)
  (if (rawequal (list_jf:size) 0)
    (do
      true)
    (do
      (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_87]
        (var layerInterface (list_jf:get index))
        (if (layerInterface:isWaypointListEmptyOrOnlyTargets)
          (do
            (set jf_ret_87 true) (set jf_val_87 false))))
      (if jf_ret_87 jf_val_87
        (do
        true)))))
(java_overload UnitWaypointBehavior2 "isWaypointListEmptyOrOnlyTargets" 0 nil "")
(fn UnitWaypointBehavior2.isCloseRange [self layerInterface targetDistance]
  (< targetDistance (- (band (+ (+ self.closeRange_pUnitWaypointBehavior2 (layerInterface:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload UnitWaypointBehavior2 "isCloseRange" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:AdvancedRTSGameLayer,INT:"))
(fn UnitWaypointBehavior2.isInSensorRange [self layerInterface targetDistance]
  (< targetDistance (- (band (+ (+ self.sensorRange_pUnitWaypointBehavior2 (layerInterface:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(do
  (java_overload UnitWaypointBehavior2 "isInSensorRange" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,INT:"))
(fn UnitWaypointBehavior2.getCurrentTargetingStateString [self]
  (var stringBuffer (StringMaker.new))
  (if (not (rawequal self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (stringBuffer:append UnitWaypointBehavior2.TARGET_LAYER)
      (stringBuffer:append self.commonSeps.SPACE)
      (stringBuffer:append (self.currentTargetLayerInterfaceP:getName))
      (stringBuffer:append " with ")
      (stringBuffer:append UnitWaypointBehavior2.TARGET_DISTANCE)
      (stringBuffer:append self.commonSeps.SPACE)
      (stringBuffer:appendint (self:getCurrentTargetDistance))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload UnitWaypointBehavior2 "getCurrentTargetingStateString" 0 nil "")
(fn UnitWaypointBehavior2.addWaypointFromUser [self advancedRTSGameLayer]
  (if (advancedRTSGameLayer:isDestroyed)
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "Trying to add a dead: " ((. (require "allbinary_java") "to_string") advancedRTSGameLayer))) 0)))
  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP:addWaypointFromUser self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
  (self.targetList:clear)
  (self.targetList:add advancedRTSGameLayer)
  (self:clearTarget)
  (values))
(do
  (java_overload UnitWaypointBehavior2 "addWaypointFromUser" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AdvancedRTSGameLayer")))) "ClassOrInterfaceType:AdvancedRTSGameLayer"))
(fn UnitWaypointBehavior2.addBuildingChase [self allbinaryLayer cellPosition]
  (if (not (pick-values 1 (: (self.buildingSteeringVisitor_pUnitWaypointBehavior2:getList) "contains" allbinaryLayer)))
    (do
      (: (self.buildingSteeringVisitor_pUnitWaypointBehavior2:getList) "add" allbinaryLayer)
      (: (self.buildingSteeringVisitor_pUnitWaypointBehavior2:getPositionList) "add" cellPosition)))
  (if (not (pick-values 1 (: (self:getSteeringVisitorList) "contains" self.buildingSteeringVisitor_pUnitWaypointBehavior2)))
    (do
      (: (self:getSteeringVisitorList) "add" self.buildingSteeringVisitor_pUnitWaypointBehavior2))))
(do
  (java_overload UnitWaypointBehavior2 "addBuildingChase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn UnitWaypointBehavior2.buildingChase [self allbinaryLayer cellPosition]
  (self.associatedAdvancedRTSGameLayer:buildingChase allbinaryLayer cellPosition))
(do
  (java_overload UnitWaypointBehavior2 "buildingChase" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition"))
(set UnitWaypointBehavior2.runningWaypointPathList (BasicArrayListD.new))
(set UnitWaypointBehavior2.TARGET_DISTANCE "Target Distance")
(set UnitWaypointBehavior2.TARGET_LAYER "Target Layer")
UnitWaypointBehavior2

