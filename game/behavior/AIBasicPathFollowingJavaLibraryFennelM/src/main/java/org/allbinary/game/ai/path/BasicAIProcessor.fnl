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
(set BasicAIProcessor.__index BasicAIProcessor)
(set BasicAIProcessor.className "BasicAIProcessor")
(set BasicAIProcessor.javaClassName "org.allbinary.game.ai.path.BasicAIProcessor")
(fn BasicAIProcessor._init_fields [self]
  (if (= self.name_f_pBasicAIProcessor nil)
    (do
      (set self.name_f_pBasicAIProcessor nil)))
  (if (= self.geographicMapCellHistory_pBasicAIProcessor nil)
    (do
      (set self.geographicMapCellHistory_pBasicAIProcessor nil)))
  (if (= self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor nil)
    (do
      (set self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor nil)))
  (if (= self.geographicMapCellPathHistoryInfo_pBasicAIProcessor nil)
    (do
      (set self.geographicMapCellPathHistoryInfo_pBasicAIProcessor nil)))
  (if (= self.basicAI_pBasicAIProcessor nil)
    (do
      (set self.basicAI_pBasicAIProcessor nil)))
  (set self.geographicMapDirectionUtil_pBasicAIProcessor (GeographicMapDirectionUtil.getInstance)))
(fn BasicAIProcessor._jinit [self name geographicMapCellHistory geographicMapCellPathHistoryInfo chosenPathList angleInfo seed]
  (BasicAIProcessor._init_fields self)
  (set self.name_f_pBasicAIProcessor name)
  (set self.geographicMapCellHistory_pBasicAIProcessor geographicMapCellHistory)
  (set self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor chosenPathList)
  (set self.geographicMapCellPathHistoryInfo_pBasicAIProcessor geographicMapCellPathHistoryInfo)
  (self:setName name)
  (self:setNewPath geographicMapCellHistory chosenPathList)
  (set self.basicAI_pBasicAIProcessor (BasicDirectionAIHelper.new (self:getName) angleInfo))
  self)
(fn BasicAIProcessor.new [...]
  (var self (setmetatable {} BasicAIProcessor))
  (BasicAIProcessor._jinit self ...)
  self)
(fn BasicAIProcessor.setNewPath [self geographicMapCellHistory chosenPathList]
  (self:setGeographicMapCellHistory geographicMapCellHistory)
  (set self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor chosenPathList)
  (self:init)
  (values))
(fn BasicAIProcessor.init [self]
  (set self.geographicMapCellPathHistoryInfo_pBasicAIProcessor (GeographicMapCellPathHistoryInfo.new))
  (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:setPreviousOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor:get (- (self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor:size) 1)))
  (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:setNextOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor:get (- (self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor:size) 1)))
  (self:update)
  (values))
(fn BasicAIProcessor.goTowardNextChosenOnPathPosition [self currentGeographicMapCellPosition]
  (var keyDirection (- 1))
  (var goToGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:getNextChosenOnPathGeographicMapCellPosition))
  (var geographicMapDirectionData (self.geographicMapDirectionUtil_pBasicAIProcessor:getDirectionFromCellPositionToAdjacentCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition))
  (if (rawequal geographicMapDirectionData (. (DirectionFactory.getInstance) "NOT_BORDERED_WITH"))
    (do
      (set geographicMapDirectionData (self.geographicMapDirectionUtil_pBasicAIProcessor:getDirectionFromCellPositionToCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition))))
  (set keyDirection (self.basicAI_pBasicAIProcessor:getAIKeyPressedFromDirection geographicMapDirectionData))
  keyDirection)
(fn BasicAIProcessor.update [self]
  (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:setNextUnvisitedOnPathGeographicMapCellPosition (: (self:getGeographicMapCellHistory) "getFirstUnvisited"))
  (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:setNextChosenOnPathGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:getNextUnvisitedOnPathGeographicMapCellPosition))
  (values))
(fn BasicAIProcessor.processAI [self myManager currentGeographicMapCellPosition]
  (var keyDirection (- 1))
  (if (self.geographicMapCellPositionBasicArrayList_pBasicAIProcessor:contains currentGeographicMapCellPosition)
    (do
      (self:update)
      (set keyDirection (self:goTowardNextChosenOnPathPosition currentGeographicMapCellPosition))
      (self.geographicMapCellPathHistoryInfo_pBasicAIProcessor:setPreviousOnPathGeographicMapCellPosition currentGeographicMapCellPosition))
    (do
      (set keyDirection (self:goTowardNextChosenOnPathPosition currentGeographicMapCellPosition))))
  keyDirection)
(fn BasicAIProcessor.getName [self]
  self.name_f_pBasicAIProcessor)
(fn BasicAIProcessor.setName [self name]
  (set self.name_f_pBasicAIProcessor name))
(fn BasicAIProcessor.getGeographicMapCellPathHistoryInfo [self]
  self.geographicMapCellPathHistoryInfo_pBasicAIProcessor)
(fn BasicAIProcessor.setGeographicMapCellPathHistoryInfo [self geographicMapCellPathHistoryInfo]
  (set self.geographicMapCellPathHistoryInfo_pBasicAIProcessor geographicMapCellPathHistoryInfo))
(fn BasicAIProcessor.getGeographicMapCellHistory [self]
  self.geographicMapCellHistory_pBasicAIProcessor)
(fn BasicAIProcessor.setGeographicMapCellHistory [self geographicMapCellHistory]
  (set self.geographicMapCellHistory_pBasicAIProcessor geographicMapCellHistory))
BasicAIProcessor

