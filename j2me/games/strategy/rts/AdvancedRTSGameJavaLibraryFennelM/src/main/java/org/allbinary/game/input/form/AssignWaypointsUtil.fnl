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
;; package org.allbinary.game.input.form
(var AssignWaypointsUtil {})
(tset package.loaded "org.allbinary.game.input.form.AssignWaypointsUtil" AssignWaypointsUtil)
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
(var AdvancedRTSGameLayer (java_lazy "org.allbinary.game.layer.AdvancedRTSGameLayer"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var UnitLayer (java_lazy "org.allbinary.game.layer.unit.UnitLayer"))
(var UnitWaypointBehavior (java_lazy "org.allbinary.game.layer.unit.UnitWaypointBehavior"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PrimaryWaypointHelper (java_lazy "org.allbinary.game.input.form.PrimaryWaypointHelper"))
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
(set AssignWaypointsUtil.__index AssignWaypointsUtil)
(set AssignWaypointsUtil.className "AssignWaypointsUtil")
(set AssignWaypointsUtil.javaClassName "org.allbinary.game.input.form.AssignWaypointsUtil")
(fn AssignWaypointsUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.WAYPOINT_EVENT_pAssignWaypointsUtil (RTSLayerEvent.new NullPathFindingLayer.NULL_PATH_FINDING_LAYER)))
(fn AssignWaypointsUtil._jinit [self]
  (AssignWaypointsUtil._init_fields self)
  self)
(fn AssignWaypointsUtil.new []
  (AssignWaypointsUtil._jinit (setmetatable {} AssignWaypointsUtil)))
(fn AssignWaypointsUtil.getInstance []
  AssignWaypointsUtil.instance_f)
(tset AssignWaypointsUtil "set" (fn [self unitLayer ownerAdvancedRTSGameLayer]
  (var (try_ok try_error try_value) (pcall (fn []
      (var list_jf (: (ownerAdvancedRTSGameLayer:getWaypointBehavior) "getOwnedWaypointList"))
      (var unitWaypointBehavior (unitLayer:getWaypointBehavior))
      (for [index (- (list_jf:size) 1) 0 (- 1)]
        (var ownedWaypointLayer (list_jf:get index))
        (self.WAYPOINT_EVENT_pAssignWaypointsUtil:setRtsLayer ownedWaypointLayer)
        (unitWaypointBehavior:onWaypointEvent self.WAYPOINT_EVENT_pAssignWaypointsUtil))
      (var waypointLayer (: (PrimaryWaypointHelper.getInstance) "getWaypointLayer"))
      (if (not (rawequal waypointLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
        (do
          (self.WAYPOINT_EVENT_pAssignWaypointsUtil:setRtsLayer waypointLayer)
          (unitWaypointBehavior:onWaypointEvent self.WAYPOINT_EVENT_pAssignWaypointsUtil))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "set" e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))))
(set AssignWaypointsUtil.instance_f (AssignWaypointsUtil.new))
AssignWaypointsUtil

