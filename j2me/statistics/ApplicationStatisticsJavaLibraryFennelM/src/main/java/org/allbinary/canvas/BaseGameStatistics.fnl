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
;; package org.allbinary.canvas
(var BaseGameStatistics {})
(tset package.loaded "org.allbinary.canvas.BaseGameStatistics" BaseGameStatistics)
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
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var ScaleFactorFactory (java_lazy "org.allbinary.logic.math.ScaleFactorFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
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
(set BaseGameStatistics.__index BaseGameStatistics)
(set BaseGameStatistics.className "BaseGameStatistics")
(set BaseGameStatistics.javaClassName "org.allbinary.canvas.BaseGameStatistics")
(fn BaseGameStatistics._init_fields [self]
  (set self.timeDelayHelper (TimeDelayHelper.new (. (require "java.lang.Integer") "MAX_VALUE")))
  (set self.updateDelayHelper (TimeDelayHelper.new 2000))
  (if (= self.totalRefreshes nil)
    (do
      (set self.totalRefreshes 0)))
  (if (= self.totalFrames nil)
    (do
      (set self.totalFrames 0)))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.DEFAULT_SCALE_FACTOR (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_FACTOR"))
  (set self.NOT "Not enough Time to Calculate")
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.STRING_ARRAY [" Total Time: " self.EMPTY_STRING " Total Frames: " self.EMPTY_STRING " Frames/10 Sec: " self.EMPTY_STRING " Total Paints: " self.EMPTY_STRING " Paints/10 Sec: " self.EMPTY_STRING])
  (set self.SPACE_CHAR " ")
  (set self.PLUS_CHAR "+")
  (set self.X_CHAR "X")
  (set self.CHAR_ARRAY [["F" "r" "a" "m" "e" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"] ["P" "a" "i" "n" "t" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"]])
  (set self.primitiveLongSingleton (PrimitiveLongSingleton.getInstance)))
(fn BaseGameStatistics._jinit [self]
  (BaseGameStatistics._init_fields self)
  self)
(fn BaseGameStatistics.new [...]
  (var self (setmetatable {} BaseGameStatistics))
  (BaseGameStatistics._jinit self ...)
  self)
(fn BaseGameStatistics.init [self]
  (self.timeDelayHelper:setStartTimeTNT)
  (set self.totalRefreshes 0)
  (set self.totalFrames 0))
(fn BaseGameStatistics.add [self string_] nil)
(fn BaseGameStatistics.process [self] nil)
(fn BaseGameStatistics.nextFrame [self]
  (set self.totalFrames (+ self.totalFrames 1)))
(fn BaseGameStatistics.nextRefresh [self]
  (set self.totalRefreshes (+ self.totalRefreshes 1)))
(fn BaseGameStatistics.getRefreshRate [self]
  (var elapsed (self.timeDelayHelper:getElapsed self.gameTickTimeDelayHelper.startTime))
  (if (> elapsed 1)
    (do
      (var time (pick-values 1 (java_idiv self.totalRefreshes (// elapsed (lshift 1 self.DEFAULT_SCALE_FACTOR)))))
      time)
    (do
      0)))
(fn BaseGameStatistics.getTimeDelayHelper [self]
  self.timeDelayHelper)
(fn BaseGameStatistics.to2DCharArray [self]
  (var totalTime (self.timeDelayHelper:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (// totalTime (lshift 1 self.DEFAULT_SCALE_FACTOR)))
  (if (and (> totalTime 0) (self.updateDelayHelper:isTime self.gameTickTimeDelayHelper.startTime))
    (do
      (var framesPerSec (pick-values 1 (java_idiv self.totalFrames totalTime)))
      (if (< framesPerSec 10)
        (do
          (tset (. self.CHAR_ARRAY 2) 1 self.SPACE_CHAR)
          (tset (. self.CHAR_ARRAY 2) 2 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ framesPerSec 1)))) (< framesPerSec 100)
        (do
          (var tens (java_idiv framesPerSec 10))
          (var removeTens (* tens 10))
          (tset (. self.CHAR_ARRAY 2) 1 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ tens 1)))
          (tset (. self.CHAR_ARRAY 2) 2 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ (- framesPerSec removeTens) 1))))
        (do
          (tset (. self.CHAR_ARRAY 2) 1 self.PLUS_CHAR)
          (tset (. self.CHAR_ARRAY 2) 2 self.PLUS_CHAR)))
      (var refreshesPerSec (pick-values 1 (java_idiv self.totalRefreshes totalTime)))
      (if (< refreshesPerSec 10)
        (do
          (tset (. self.CHAR_ARRAY 4) 1 self.X_CHAR)
          (tset (. self.CHAR_ARRAY 4) 2 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ refreshesPerSec 1)))) (< refreshesPerSec 100)
        (do
          (var tens (java_idiv refreshesPerSec 10))
          (var removeTens (* tens 10))
          (tset (. self.CHAR_ARRAY 4) 1 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ (java_idiv refreshesPerSec 10) 1)))
          (tset (. self.CHAR_ARRAY 4) 2 (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ (- refreshesPerSec removeTens) 1))))
        (do
          (tset (. self.CHAR_ARRAY 4) 1 self.PLUS_CHAR)
          (tset (. self.CHAR_ARRAY 4) 2 self.PLUS_CHAR)))))
  self.CHAR_ARRAY)
(fn BaseGameStatistics.toStringArray [self]
  (var totalTime (self.timeDelayHelper:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_idiv totalTime 10000)))
  (if (> totalTime 0)
    (do
      (tset self.STRING_ARRAY 2 (tostring totalTime))
      (tset self.STRING_ARRAY 4 (tostring self.totalFrames))
      (tset self.STRING_ARRAY 6 (tostring (java_idiv self.totalFrames totalTime)))
      (tset self.STRING_ARRAY 8 (tostring self.totalRefreshes))
      (tset self.STRING_ARRAY 10 (tostring (java_idiv self.totalRefreshes totalTime))))
    (do
      (var string_ self.EMPTY_STRING)
      (tset self.STRING_ARRAY 2 string_)
      (tset self.STRING_ARRAY 4 string_)
      (tset self.STRING_ARRAY 6 string_)
      (tset self.STRING_ARRAY 8 string_)
      (tset self.STRING_ARRAY 10 string_)))
  self.STRING_ARRAY)
(fn BaseGameStatistics.toStringAt [self totalTime]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (. self.STRING_ARRAY 1))
  (stringBuffer:appendlong totalTime)
  (stringBuffer:append (. self.STRING_ARRAY 3))
  (stringBuffer:appendlong self.totalFrames)
  (stringBuffer:append (. self.STRING_ARRAY 5))
  (stringBuffer:appendlong (java_idiv self.totalFrames totalTime))
  (if (> self.totalRefreshes 0)
    (do
      (stringBuffer:append (. self.STRING_ARRAY 7))
      (stringBuffer:appendlong self.totalRefreshes)
      (stringBuffer:append (. self.STRING_ARRAY 9))
      (stringBuffer:appendlong (java_idiv self.totalRefreshes totalTime))
      (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))))
  (tostring stringBuffer))
(fn BaseGameStatistics.toString [self]
  (var totalTime (self.timeDelayHelper:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_idiv totalTime 1000)))
  (if (> totalTime 0)
    (do
      (self:toStringAt totalTime))
    (do
      self.NOT)))
(do
  (set BaseGameStatistics.__tostring (fn [self]
      (self:toString))))
BaseGameStatistics

