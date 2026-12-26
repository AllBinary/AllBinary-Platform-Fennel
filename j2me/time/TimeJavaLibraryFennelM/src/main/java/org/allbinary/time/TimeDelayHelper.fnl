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
;; package org.allbinary.time
(var TimeDelayHelper {})
(tset package.loaded "org.allbinary.time.TimeDelayHelper" TimeDelayHelper)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set TimeDelayHelper.__index TimeDelayHelper)
(set TimeDelayHelper.className "TimeDelayHelper")
(set TimeDelayHelper.javaClassName "org.allbinary.time.TimeDelayHelper")
(fn TimeDelayHelper._init_fields [self]
  (set self.startTime_pTimeDelayHelper (- 1))
  (set self.elapsedTimeAtPause_pTimeDelayHelper (. (require "java.lang.Long") "MIN_VALUE"))
  (if (= self.delay nil)
    (do
      (set self.delay 0))))
(fn TimeDelayHelper._jinit [self delay]
  (TimeDelayHelper._init_fields self)
  (set self.delay delay)
  (self:setStartTimeTNT)
  self)
(fn TimeDelayHelper.new [...]
  (var self (setmetatable {} TimeDelayHelper))
  (TimeDelayHelper._jinit self ...)
  self)
(fn TimeDelayHelper.isTimeTNT [self]
  (var currentTime ((. (require "java.lang.System") "currentTimeMillis")))
  (if (> (- currentTime self.startTime_pTimeDelayHelper) self.delay)
    (do
      (set self.startTime_pTimeDelayHelper currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeSinceTNT [self delay]
  (var currentTime ((. (require "java.lang.System") "currentTimeMillis")))
  (if (> (- currentTime self.startTime_pTimeDelayHelper) delay)
    (do
      (set self.startTime_pTimeDelayHelper currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTime [self currentTime]
  (if (> (- currentTime self.startTime_pTimeDelayHelper) self.delay)
    (do
      (set self.startTime_pTimeDelayHelper currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeWithoutReset [self currentTime]
  (if (> (- currentTime self.startTime_pTimeDelayHelper) self.delay)
    (do
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeSince [self delay currentTime]
  (if (> (- currentTime self.startTime_pTimeDelayHelper) self.delay)
    (do
      (set self.startTime_pTimeDelayHelper currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.getElapsedTNT [self]
  (- ((. (require "java.lang.System") "currentTimeMillis")) self.startTime_pTimeDelayHelper))
(fn TimeDelayHelper.getElapsed [self currentTime]
  (- currentTime self.startTime_pTimeDelayHelper))
(fn TimeDelayHelper.isElapsed [self currentTime time]
  (if (> (self:getElapsed currentTime) time)
    (do
      true)
    (do
      false)))
(fn TimeDelayHelper.isElapsedTNT [self time]
  (if (> (self:getElapsedTNT) time)
    (do
      true)
    (do
      false)))
(fn TimeDelayHelper.setStartTime [self startTime]
  (set self.startTime_pTimeDelayHelper startTime))
(fn TimeDelayHelper.getStartTime [self]
  self.startTime_pTimeDelayHelper)
(fn TimeDelayHelper.setStartTimeTNT [self]
  (set self.startTime_pTimeDelayHelper ((. (require "java.lang.System") "currentTimeMillis"))))
(fn TimeDelayHelper.pause [self]
  (set self.elapsedTimeAtPause_pTimeDelayHelper (self:getElapsedTNT))
  (set self.startTime_pTimeDelayHelper (. (require "java.lang.Long") "MAX_VALUE")))
(fn TimeDelayHelper.resume [self]
  (if (not (rawequal self.elapsedTimeAtPause_pTimeDelayHelper (. (require "java.lang.Long") "MIN_VALUE")))
    (do
      (set self.startTime_pTimeDelayHelper (+ ((. (require "java.lang.System") "currentTimeMillis")) self.elapsedTimeAtPause_pTimeDelayHelper))
      (set self.elapsedTimeAtPause_pTimeDelayHelper (. (require "java.lang.Long") "MIN_VALUE"))
      (self:setStartTimeTNT)
      true)
    (do
      false)))
(fn TimeDelayHelper.toStringAt [self currentTime]
  (var elapsed (self:getElapsed currentTime))
  (if (> elapsed 0)
    (do
      (var commonLabels (CommonLabels.getInstance))
      (var elapsedAsString ((. (require "java.lang.Long") "toString") elapsed))
      ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.START) "appendlong" self.startTime_pTimeDelayHelper) "append" commonLabels.CURRENT) "appendlong" currentTime) "append" commonLabels.ELAPSED) "append" elapsedAsString)))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn TimeDelayHelper.toString [self]
  (var currentTime ((. (require "java.lang.System") "currentTimeMillis")))
  (var elapsed (self:getElapsed currentTime))
  (if (> elapsed 0)
    (do
      (var commonLabels (CommonLabels.getInstance))
      (var elapsedAsString ((. (require "java.lang.Long") "toString") elapsed))
      ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.START) "appendlong" self.startTime_pTimeDelayHelper) "append" commonLabels.CURRENT) "appendlong" currentTime) "append" commonLabels.ELAPSED) "append" elapsedAsString)))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(do
  (set TimeDelayHelper.__tostring (fn [self]
      (self:toString))))
TimeDelayHelper

