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
;; package org.allbinary.game.ai.path
(var BasicAIProcessor {})
(tset package.loaded "org.allbinary.game.ai.path.BasicAIProcessor" BasicAIProcessor)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var GeographicMapCellHistory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapDirectionUtil (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil"))
(var GeographicMapCellPathHistoryInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo"))
(var BasicDirectionAIHelper (java_lazy "org.allbinary.game.ai.path.BasicDirectionAIHelper"))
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
(set BasicAIProcessor.__index BasicAIProcessor)
(set BasicAIProcessor.className "BasicAIProcessor")
(set BasicAIProcessor.javaClassName "org.allbinary.game.ai.path.BasicAIProcessor")
(fn BasicAIProcessor._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.geographicMapCellHistory nil)
    (do
      (set self.geographicMapCellHistory nil)))
  (if (= self.geographicMapCellPositionBasicArrayList nil)
    (do
      (set self.geographicMapCellPositionBasicArrayList nil)))
  (if (= self.geographicMapCellPathHistoryInfo nil)
    (do
      (set self.geographicMapCellPathHistoryInfo nil)))
  (if (= self.basicAI nil)
    (do
      (set self.basicAI nil)))
  (set self.geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance)))
(fn BasicAIProcessor._jinit [self name geographicMapCellHistory geographicMapCellPathHistoryInfo chosenPathList angleInfo seed]
  (BasicAIProcessor._init_fields self)
  (set self.name_f name)
  (set self.geographicMapCellHistory geographicMapCellHistory)
  (set self.geographicMapCellPositionBasicArrayList chosenPathList)
  (set self.geographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo)
  (self:setName name)
  (self:setNewPath geographicMapCellHistory chosenPathList)
  (set self.basicAI (BasicDirectionAIHelper.new (self:getName) angleInfo))
  self)
(fn BasicAIProcessor.new [...]
  (var self (setmetatable {} BasicAIProcessor))
  (BasicAIProcessor._jinit self ...)
  self)
(fn BasicAIProcessor.setNewPath [self geographicMapCellHistory chosenPathList]
  (self:setGeographicMapCellHistory geographicMapCellHistory)
  (set self.geographicMapCellPositionBasicArrayList chosenPathList)
  (self:init)
  (values))
(fn BasicAIProcessor.init [self]
  (set self.geographicMapCellPathHistoryInfo (GeographicMapCellPathHistoryInfo.new))
  (self.geographicMapCellPathHistoryInfo:setPreviousOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList:get (- (self.geographicMapCellPositionBasicArrayList:size) 1)))
  (self.geographicMapCellPathHistoryInfo:setNextOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList:get (- (self.geographicMapCellPositionBasicArrayList:size) 1)))
  (self:update)
  (values))
(fn BasicAIProcessor.goTowardNextChosenOnPathPosition [self currentGeographicMapCellPosition]
  (var keyDirection (- 1))
  (var goToGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo:getNextChosenOnPathGeographicMapCellPosition))
  (var geographicMapDirectionData (self.geographicMapDirectionUtil:getDirectionFromCellPositionToAdjacentCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition))
  (if (rawequal geographicMapDirectionData (. (DirectionFactory.getInstance) "NOT_BORDERED_WITH"))
    (do
      (set geographicMapDirectionData (self.geographicMapDirectionUtil:getDirectionFromCellPositionToCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition))))
  (set keyDirection (self.basicAI:getAIKeyPressedFromDirection geographicMapDirectionData))
  keyDirection)
(fn BasicAIProcessor.update [self]
  (self.geographicMapCellPathHistoryInfo:setNextUnvisitedOnPathGeographicMapCellPosition (: (self:getGeographicMapCellHistory) "getFirstUnvisited"))
  (self.geographicMapCellPathHistoryInfo:setNextChosenOnPathGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo:getNextUnvisitedOnPathGeographicMapCellPosition))
  (values))
(fn BasicAIProcessor.processAI [self myManager currentGeographicMapCellPosition]
  (var keyDirection (- 1))
  (if (self.geographicMapCellPositionBasicArrayList:contains currentGeographicMapCellPosition)
    (do
      (self:update)
      (set keyDirection (self:goTowardNextChosenOnPathPosition currentGeographicMapCellPosition))
      (self.geographicMapCellPathHistoryInfo:setPreviousOnPathGeographicMapCellPosition currentGeographicMapCellPosition))
    (do
      (set keyDirection (self:goTowardNextChosenOnPathPosition currentGeographicMapCellPosition))))
  keyDirection)
(fn BasicAIProcessor.getName [self]
  self.name_f)
(fn BasicAIProcessor.setName [self name]
  (set self.name_f name))
(fn BasicAIProcessor.getGeographicMapCellPathHistoryInfo [self]
  self.geographicMapCellPathHistoryInfo)
(fn BasicAIProcessor.setGeographicMapCellPathHistoryInfo [self geographicMapCellPathHistoryInfo]
  (set self.geographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo))
(fn BasicAIProcessor.getGeographicMapCellHistory [self]
  self.geographicMapCellHistory)
(fn BasicAIProcessor.setGeographicMapCellHistory [self geographicMapCellHistory]
  (set self.geographicMapCellHistory geographicMapCellHistory))
BasicAIProcessor

