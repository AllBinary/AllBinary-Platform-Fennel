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
;; package org.allbinary.media.graphics.geography.pathfinding
(var PathFindingNodeCostInfoFactoryBase {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase" PathFindingNodeCostInfoFactoryBase)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var PathFindingNodeCostInfoFactoryBaseInterface (require "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBaseInterface"))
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
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set PathFindingNodeCostInfoFactoryBase.__index PathFindingNodeCostInfoFactoryBase)
(set PathFindingNodeCostInfoFactoryBase.className "PathFindingNodeCostInfoFactoryBase")
(set PathFindingNodeCostInfoFactoryBase.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase")
(set PathFindingNodeCostInfoFactoryBase.java_implements " PathFindingNodeCostInfoFactoryBaseInterface ")
(do
  (set PathFindingNodeCostInfoFactoryBase.java_interfaces (fn []
      [PathFindingNodeCostInfoFactoryBaseInterface])))
(fn PathFindingNodeCostInfoFactoryBase._jinit [self]
  self)
(fn PathFindingNodeCostInfoFactoryBase.new []
  (PathFindingNodeCostInfoFactoryBase._jinit (setmetatable {} PathFindingNodeCostInfoFactoryBase)))
(fn PathFindingNodeCostInfoFactoryBase.create [self geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PathFindingNodeCostInfoFactoryBase.getTotalCost [self geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (PathFindingNodeCostInfoFactoryBase.new))
PathFindingNodeCostInfoFactoryBase

