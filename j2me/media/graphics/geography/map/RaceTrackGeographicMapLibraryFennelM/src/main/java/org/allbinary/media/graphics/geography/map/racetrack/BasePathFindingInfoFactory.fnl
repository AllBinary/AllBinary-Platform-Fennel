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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var BasePathFindingInfoFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory" BasePathFindingInfoFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
(var PathFindingNode (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode"))
(var GeographicMapCellPositionFactoryInitVisitorInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var RaceTrackRoadsGeographicMapCellHistoryFactory (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory"))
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
(set BasePathFindingInfoFactory.__index BasePathFindingInfoFactory)
(set BasePathFindingInfoFactory.className "BasePathFindingInfoFactory")
(set BasePathFindingInfoFactory.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory")
(fn BasePathFindingInfoFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn BasePathFindingInfoFactory._jinit [self]
  (BasePathFindingInfoFactory._init_fields self)
  self)
(fn BasePathFindingInfoFactory.new []
  (BasePathFindingInfoFactory._jinit (setmetatable {} BasePathFindingInfoFactory)))
(fn BasePathFindingInfoFactory.init [self geographicMapInterface pathFindingInfo mapArray]
  (var RaceTrackGeographicMapCellPositionFactoryInitVisitor {})
  (set RaceTrackGeographicMapCellPositionFactoryInitVisitor.__index RaceTrackGeographicMapCellPositionFactoryInitVisitor)
  (set RaceTrackGeographicMapCellPositionFactoryInitVisitor.className "RaceTrackGeographicMapCellPositionFactoryInitVisitor")
  (set RaceTrackGeographicMapCellPositionFactoryInitVisitor.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory$RaceTrackGeographicMapCellPositionFactoryInitVisitor")
  (set RaceTrackGeographicMapCellPositionFactoryInitVisitor.java_implements " GeographicMapCellPositionFactoryInitVisitorInterface ")
  (set RaceTrackGeographicMapCellPositionFactoryInitVisitor.java_interfaces (fn []
      [GeographicMapCellPositionFactoryInitVisitorInterface]))
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields [self]
    (if (= self.startLineId nil)
      (do
        (set self.startLineId 0)))
    (if (= self.finishLineId nil)
      (do
        (set self.finishLineId 0)))
    (if (= self.pathFindingInfoFactory nil)
      (do
        (set self.pathFindingInfoFactory nil)))
    (if (= self.geographicMapInterface nil)
      (do
        (set self.geographicMapInterface nil)))
    (if (= self.pathFindingInfo nil)
      (do
        (set self.pathFindingInfo nil)))
    (if (= self.mapArray nil)
      (do
        (set self.mapArray nil))))
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit [self pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray]
    (RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields self)
    (set self.pathFindingInfoFactory pathFindingInfoFactory)
    (set self.geographicMapInterface geographicMapInterface)
    (set self.pathFindingInfo pathFindingInfo)
    (set self.mapArray mapArray)
    (var raceTrackGeographicMapCellTypeFactory (geographicMapInterface:getGeographicMapCellTypeFactory))
    (set self.startLineId (raceTrackGeographicMapCellTypeFactory:getStartType))
    (set self.finishLineId (raceTrackGeographicMapCellTypeFactory:getEndType))
    self)
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor.new [...]
    (var self (setmetatable {} RaceTrackGeographicMapCellPositionFactoryInitVisitor))
    (RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit self ...)
    self)
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor.newEnclosed [outer ...]
    (var self (setmetatable {"__javaOuter" outer} RaceTrackGeographicMapCellPositionFactoryInitVisitor))
    (RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit self ...)
    self)
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor.visit [self tiledLayer cellPosition]
    (var row (cellPosition:getRow))
    (var column (cellPosition:getColumn))
    (var (try_ok try_error try_value) (pcall (fn []
      (var cellTypeId (. (. self.mapArray (+ row 1)) (+ column 1)))
      (var geographicCellType (self.geographicMapInterface:getCellTypeFromMapCellTypeInt cellTypeId))
      (if (rawequal geographicCellType self.startLineId)
        (do
          (self.pathFindingInfoFactory:addStartPathFindingNode self.pathFindingInfo cellPosition)))
      (if (rawequal geographicCellType self.finishLineId)
        (do
          (if (rawequal geographicCellType self.startLineId)
            (do
              (self.pathFindingInfoFactory:addEndPathFindingNode self.pathFindingInfo (: (self.geographicMapInterface:getGeographicMapCellPositionFactoryInterface) "getInstance" self.geographicMapInterface (cellPosition:getColumn) (cellPosition:getRow) (tiledLayer:getColumns) (tiledLayer:getRows) (tiledLayer:getCellWidth) (tiledLayer:getCellHeight))))
            (do
              (self.pathFindingInfoFactory:addEndPathFindingNode self.pathFindingInfo cellPosition)))))
      (var raceTrackGeographicMapCellTypeFactory (self.geographicMapInterface:getGeographicMapCellTypeFactory))
      (var geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
      (if (raceTrackGeographicMapCellTypeFactory:isPath (geographicMapCellTypeFactory:get geographicCellType))
        (do
          (: (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) "track" cellPosition))))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (var commonSeps (CommonSeps.getInstance))
        (self.pathFindingInfoFactory.logUtil:put (tostring (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" commonSeps.BRACKET_OPEN) "appendint" row) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" column) "append" "] in [") "appendint" (or self.mapArray.n (length self.mapArray))) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" (or (. (. self.mapArray 1) "n") (length (. self.mapArray 1)))) "append" commonSeps.BRACKET_CLOSE)) self "visit" e)
        (error e 0))))
  (: (geographicMapInterface:getGeographicMapCellPositionFactory) "visit" (RaceTrackGeographicMapCellPositionFactoryInitVisitor.newEnclosed self self geographicMapInterface pathFindingInfo mapArray))
  (values))
(fn BasePathFindingInfoFactory.addStartPathFindingNode [self pathFindingInfo startGeographicMapCellPosition]
  (pathFindingInfo:addStartPathFindingNode (PathFindingNode.new (. (NullUtil.getInstance) "NULL_OBJECT") startGeographicMapCellPosition))
  (values))
(fn BasePathFindingInfoFactory.addEndPathFindingNode [self pathFindingInfo endGeographicMapCellPosition]
  (pathFindingInfo:addEndPathFindingNode (PathFindingNode.new (. (NullUtil.getInstance) "NULL_OBJECT") endGeographicMapCellPosition))
  (values))
(fn BasePathFindingInfoFactory.getInstancePathFindingInfo [self geographicMapInterface graphArray]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
BasePathFindingInfoFactory

