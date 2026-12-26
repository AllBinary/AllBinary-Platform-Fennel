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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var ScaleFactorFactory (java_lazy "org.allbinary.logic.math.ScaleFactorFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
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
(set BaseGameStatistics.__index BaseGameStatistics)
(set BaseGameStatistics.className "BaseGameStatistics")
(set BaseGameStatistics.javaClassName "org.allbinary.canvas.BaseGameStatistics")
(fn BaseGameStatistics._init_fields [self]
  (set self.timeDelayHelper_pBaseGameStatistics (TimeDelayHelper.new (. (require "java.lang.Integer") "MAX_VALUE")))
  (set self.updateDelayHelper_pBaseGameStatistics (TimeDelayHelper.new 2000))
  (if (= self.totalRefreshes_pBaseGameStatistics nil)
    (do
      (set self.totalRefreshes_pBaseGameStatistics 0)))
  (if (= self.totalFrames_pBaseGameStatistics nil)
    (do
      (set self.totalFrames_pBaseGameStatistics 0)))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_FACTOR"))
  (set self.NOT "Not enough Time to Calculate")
  (set self.EMPTY_STRING_pBaseGameStatistics (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.STRING_ARRAY_pBaseGameStatistics [" Total Time: " self.EMPTY_STRING_pBaseGameStatistics " Total Frames: " self.EMPTY_STRING_pBaseGameStatistics " Frames/10 Sec: " self.EMPTY_STRING_pBaseGameStatistics " Total Paints: " self.EMPTY_STRING_pBaseGameStatistics " Paints/10 Sec: " self.EMPTY_STRING_pBaseGameStatistics])
  (set self.SPACE_CHAR_pBaseGameStatistics " ")
  (set self.PLUS_CHAR_pBaseGameStatistics "+")
  (set self.X_CHAR_pBaseGameStatistics "X")
  (set self.CHAR_ARRAY_pBaseGameStatistics [["F" "r" "a" "m" "e" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"] ["P" "a" "i" "n" "t" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"]])
  (set self.primitiveLongSingleton_pBaseGameStatistics (PrimitiveLongSingleton.getInstance)))
(fn BaseGameStatistics._jinit [self]
  (BaseGameStatistics._init_fields self)
  self)
(fn BaseGameStatistics.new [...]
  (var self (setmetatable {} BaseGameStatistics))
  (BaseGameStatistics._jinit self ...)
  self)
(fn BaseGameStatistics.init [self]
  (self.timeDelayHelper_pBaseGameStatistics:setStartTimeTNT)
  (set self.totalRefreshes_pBaseGameStatistics 0)
  (set self.totalFrames_pBaseGameStatistics 0))
(fn BaseGameStatistics.add [self string_] nil)
(fn BaseGameStatistics.process [self] nil)
(fn BaseGameStatistics.nextFrame [self]
  (set self.totalFrames_pBaseGameStatistics (+ self.totalFrames_pBaseGameStatistics 1)))
(fn BaseGameStatistics.nextRefresh [self]
  (set self.totalRefreshes_pBaseGameStatistics (+ self.totalRefreshes_pBaseGameStatistics 1)))
(fn BaseGameStatistics.getRefreshRate [self]
  (var elapsed (self.timeDelayHelper_pBaseGameStatistics:getElapsed self.gameTickTimeDelayHelper.startTime))
  (if (> elapsed 1)
    (do
      (var time (- (band (+ (pick-values 1 (java_ldiv self.totalRefreshes_pBaseGameStatistics (pick-values 1 (java_lsar elapsed self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics)))) 0x8000) 0xFFFF) 0x8000))
      time)
    (do
      0)))
(fn BaseGameStatistics.getTimeDelayHelper [self]
  self.timeDelayHelper_pBaseGameStatistics)
(fn BaseGameStatistics.to2DCharArray [self]
  (var totalTime (self.timeDelayHelper_pBaseGameStatistics:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_lsar totalTime self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics)))
  (if (and (> totalTime 0) (self.updateDelayHelper_pBaseGameStatistics:isTime self.gameTickTimeDelayHelper.startTime))
    (do
      (var framesPerSec (- (band (+ (pick-values 1 (java_ldiv self.totalFrames_pBaseGameStatistics totalTime)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (< framesPerSec 10)
        (do
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 1 self.SPACE_CHAR_pBaseGameStatistics)
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 2 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ framesPerSec 1)))) (< framesPerSec 100)
        (do
          (var tens (java_idiv framesPerSec 10))
          (var removeTens (- (band (+ (* tens 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 1 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ tens 1)))
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 2 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ (- framesPerSec removeTens) 1))))
        (do
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 1 self.PLUS_CHAR_pBaseGameStatistics)
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 2) 2 self.PLUS_CHAR_pBaseGameStatistics)))
      (var refreshesPerSec (- (band (+ (pick-values 1 (java_ldiv self.totalRefreshes_pBaseGameStatistics totalTime)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (< refreshesPerSec 10)
        (do
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 1 self.X_CHAR_pBaseGameStatistics)
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 2 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ refreshesPerSec 1)))) (< refreshesPerSec 100)
        (do
          (var tens (java_idiv refreshesPerSec 10))
          (var removeTens (- (band (+ (* tens 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 1 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ (java_idiv refreshesPerSec 10) 1)))
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 2 (. self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY (+ (- refreshesPerSec removeTens) 1))))
        (do
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 1 self.PLUS_CHAR_pBaseGameStatistics)
          (tset (. self.CHAR_ARRAY_pBaseGameStatistics 4) 2 self.PLUS_CHAR_pBaseGameStatistics)))))
  self.CHAR_ARRAY_pBaseGameStatistics)
(fn BaseGameStatistics.toStringArray [self]
  (var totalTime (self.timeDelayHelper_pBaseGameStatistics:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_ldiv totalTime 10000)))
  (if (> totalTime 0)
    (do
      (tset self.STRING_ARRAY_pBaseGameStatistics 2 ((. (require "java.lang.Long") "toString") totalTime))
      (tset self.STRING_ARRAY_pBaseGameStatistics 4 ((. (require "java.lang.Long") "toString") self.totalFrames_pBaseGameStatistics))
      (tset self.STRING_ARRAY_pBaseGameStatistics 6 ((. (require "java.lang.Long") "toString") (java_ldiv self.totalFrames_pBaseGameStatistics totalTime)))
      (tset self.STRING_ARRAY_pBaseGameStatistics 8 ((. (require "java.lang.Long") "toString") self.totalRefreshes_pBaseGameStatistics))
      (tset self.STRING_ARRAY_pBaseGameStatistics 10 ((. (require "java.lang.Long") "toString") (java_ldiv self.totalRefreshes_pBaseGameStatistics totalTime))))
    (do
      (var string_ self.EMPTY_STRING_pBaseGameStatistics)
      (tset self.STRING_ARRAY_pBaseGameStatistics 2 string_)
      (tset self.STRING_ARRAY_pBaseGameStatistics 4 string_)
      (tset self.STRING_ARRAY_pBaseGameStatistics 6 string_)
      (tset self.STRING_ARRAY_pBaseGameStatistics 8 string_)
      (tset self.STRING_ARRAY_pBaseGameStatistics 10 string_)))
  self.STRING_ARRAY_pBaseGameStatistics)
(fn BaseGameStatistics.toStringAt [self totalTime]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (. self.STRING_ARRAY_pBaseGameStatistics 1))
  (stringBuffer:appendlong totalTime)
  (stringBuffer:append (. self.STRING_ARRAY_pBaseGameStatistics 3))
  (stringBuffer:appendlong self.totalFrames_pBaseGameStatistics)
  (stringBuffer:append (. self.STRING_ARRAY_pBaseGameStatistics 5))
  (stringBuffer:appendlong (java_ldiv self.totalFrames_pBaseGameStatistics totalTime))
  (if (> self.totalRefreshes_pBaseGameStatistics 0)
    (do
      (stringBuffer:append (. self.STRING_ARRAY_pBaseGameStatistics 7))
      (stringBuffer:appendlong self.totalRefreshes_pBaseGameStatistics)
      (stringBuffer:append (. self.STRING_ARRAY_pBaseGameStatistics 9))
      (stringBuffer:appendlong (java_ldiv self.totalRefreshes_pBaseGameStatistics totalTime))
      (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn BaseGameStatistics.toString [self]
  (var totalTime (self.timeDelayHelper_pBaseGameStatistics:getElapsed self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_ldiv totalTime 1000)))
  (if (> totalTime 0)
    (do
      (self:toStringAt totalTime))
    (do
      self.NOT)))
(do
  (set BaseGameStatistics.__tostring (fn [self]
      (self:toString))))
BaseGameStatistics

