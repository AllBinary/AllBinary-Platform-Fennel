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
;; package org.allbinary.media.graphics.geography.pathfinding
(var PathFindingNode {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode" PathFindingNode)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set PathFindingNode.__index PathFindingNode)
(set PathFindingNode.className "PathFindingNode")
(set PathFindingNode.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode")
(fn PathFindingNode._init_fields [self]
  (set self.parent (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
(fn PathFindingNode._jinit [self parent geographicMapCellPosition]
  (PathFindingNode._init_fields self)
  (set self.parent parent)
  (self:setGeographicMapCellPositionP geographicMapCellPosition)
  (if (rawequal self.geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (do
      (error ((. (require "java.lang.Exception") "new") "No GeographicMapCellPosition") 0)))
  self)
(fn PathFindingNode.new [...]
  (var self (setmetatable {} PathFindingNode))
  (PathFindingNode._jinit self ...)
  self)
(fn PathFindingNode.getParentP [self]
  self.parent)
(fn PathFindingNode.setGeographicMapCellPositionP [self geographicMapCellPosition]
  (set self.geographicMapCellPosition geographicMapCellPosition))
(fn PathFindingNode.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append (. (CommonLabels.getInstance) "COLON_SEP"))
  (stringBuffer:append " Path: ")
  (stringBuffer:append (tostring self.geographicMapCellPosition))
  (var pathFindingNode (self:getParentP))
  (while (not (rawequal pathFindingNode nil))
    (stringBuffer:append (tostring pathFindingNode.geographicMapCellPosition))
    (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
    (set pathFindingNode (pathFindingNode:getParentP)))
  (tostring stringBuffer))
(do
  (set PathFindingNode.__tostring (fn [self]
      (self:toString))))
PathFindingNode

