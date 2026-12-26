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
    (if (= self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor 0)))
    (if (= self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor 0)))
    (if (= self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)))
    (if (= self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)))
    (if (= self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)))
    (if (= self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil)
      (do
        (set self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor nil))))
  (fn RaceTrackGeographicMapCellPositionFactoryInitVisitor._jinit [self pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray]
    (RaceTrackGeographicMapCellPositionFactoryInitVisitor._init_fields self)
    (set self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor pathFindingInfoFactory)
    (set self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor geographicMapInterface)
    (set self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor pathFindingInfo)
    (set self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor mapArray)
    (var raceTrackGeographicMapCellTypeFactory (geographicMapInterface:getGeographicMapCellTypeFactory))
    (set self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor (raceTrackGeographicMapCellTypeFactory:getStartType))
    (set self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor (raceTrackGeographicMapCellTypeFactory:getEndType))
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
      (var cellTypeId (. (. self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor (+ row 1)) (+ column 1)))
      (var geographicCellType (self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:getCellTypeFromMapCellTypeInt cellTypeId))
      (if (rawequal geographicCellType self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
        (do
          (self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:addStartPathFindingNode self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor cellPosition)))
      (if (rawequal geographicCellType self.finishLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
        (do
          (if (rawequal geographicCellType self.startLineId_pRaceTrackGeographicMapCellPositionFactoryInitVisitor)
            (do
              (self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:addEndPathFindingNode self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor (: (self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:getGeographicMapCellPositionFactoryInterface) "getInstance" self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor (cellPosition:getColumn) (cellPosition:getRow) (tiledLayer:getColumns) (tiledLayer:getRows) (tiledLayer:getCellWidth) (tiledLayer:getCellHeight))))
            (do
              (self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:addEndPathFindingNode self.pathFindingInfo_pRaceTrackGeographicMapCellPositionFactoryInitVisitor cellPosition)))))
      (var raceTrackGeographicMapCellTypeFactory (self.geographicMapInterface_pRaceTrackGeographicMapCellPositionFactoryInitVisitor:getGeographicMapCellTypeFactory))
      (var geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
      (if (raceTrackGeographicMapCellTypeFactory:isPath (geographicMapCellTypeFactory:get geographicCellType))
        (do
          (: (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) "track" cellPosition))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (var commonSeps (CommonSeps.getInstance))
            (self.pathFindingInfoFactory_pRaceTrackGeographicMapCellPositionFactoryInitVisitor.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" commonSeps.BRACKET_OPEN) "appendint" row) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" column) "append" "] in [") "appendint" (or self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor.n (length self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor))) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" (or (. (. self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor 1) "n") (length (. self.mapArray_pRaceTrackGeographicMapCellPositionFactoryInitVisitor 1)))) "append" commonSeps.BRACKET_CLOSE)) self "visit" e)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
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

