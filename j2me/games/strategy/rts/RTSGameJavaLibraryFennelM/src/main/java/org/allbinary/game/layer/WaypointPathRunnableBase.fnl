;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var WaypointPathRunnableBase {})
(tset package.loaded "org.allbinary.game.layer.WaypointPathRunnableBase" WaypointPathRunnableBase)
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
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LayerDistanceUtil (java_lazy "org.allbinary.math.LayerDistanceUtil"))
(var PriorityRunnable (java_lazy "org.allbinary.thread.PriorityRunnable"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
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
(set WaypointPathRunnableBase.__index WaypointPathRunnableBase)
(set WaypointPathRunnableBase.className "WaypointPathRunnableBase")
(set WaypointPathRunnableBase.javaClassName "org.allbinary.game.layer.WaypointPathRunnableBase")
(set WaypointPathRunnableBase.java_implements " RunnableInterface PriorityRunnable ")
(do
  (set WaypointPathRunnableBase.java_interfaces (fn []
      [RunnableInterface PriorityRunnable])))
(fn WaypointPathRunnableBase._init_fields [self]
  (set self.layerDistanceUtil_pWaypointPathRunnableBase (LayerDistanceUtil.getInstance))
  (set self.pathFindingLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  (set self.targetPathFindingLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  (set self.priorityP (. (require "java.lang.Integer") "MAX_VALUE"))
  (if (= self.runningP nil)
    (do
      (set self.runningP false))))
(fn WaypointPathRunnableBase._jinit [self]
  (WaypointPathRunnableBase._init_fields self)
  self)
(fn WaypointPathRunnableBase.new []
  (WaypointPathRunnableBase._jinit (setmetatable {} WaypointPathRunnableBase)))
(fn WaypointPathRunnableBase.isRunning [self]
  self.runningP)
(fn WaypointPathRunnableBase.setRunning [self isRunning]
  (set self.runningP isRunning))
(fn WaypointPathRunnableBase.setThread [self thread] nil)
(fn WaypointPathRunnableBase.setTargetLayer [self waypointLayer]
  (set self.targetPathFindingLayer waypointLayer)
  (self:setPriority)
  (values))
(fn WaypointPathRunnableBase.setPriority [self]
  (var pathFindingLayer self.pathFindingLayer)
  (var targetLayer self.targetPathFindingLayer)
  (if (not (rawequal targetLayer nil))
    (do
      (var distance (self.layerDistanceUtil_pWaypointPathRunnableBase:getDistance targetLayer pathFindingLayer))
      (var distanceCategory (java_idiv distance 70))
      (set self.priorityP distanceCategory))))
(fn WaypointPathRunnableBase.getTargetLayer [self]
  self.targetPathFindingLayer)
(fn WaypointPathRunnableBase.setUnitLayer [self unitLayer]
  (set self.pathFindingLayer unitLayer))
(fn WaypointPathRunnableBase.getPriority [self]
  self.priorityP)
(fn WaypointPathRunnableBase.isDone [self]
  true)
(fn WaypointPathRunnableBase.run [self] nil)
(fn WaypointPathRunnableBase.reset [self] nil)
WaypointPathRunnableBase

