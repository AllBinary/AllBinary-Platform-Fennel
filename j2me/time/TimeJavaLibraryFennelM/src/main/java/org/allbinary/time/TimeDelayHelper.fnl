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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set TimeDelayHelper.__index TimeDelayHelper)
(set TimeDelayHelper.className "TimeDelayHelper")
(set TimeDelayHelper.javaClassName "org.allbinary.time.TimeDelayHelper")
(fn TimeDelayHelper._init_fields [self]
  (set self.startTime (- 1))
  (set self.elapsedTimeAtPause (. (require "java.lang.Long") "MIN_VALUE"))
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
  (if (> (- currentTime self.startTime) self.delay)
    (do
      (set self.startTime currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeSinceTNT [self delay]
  (var currentTime ((. (require "java.lang.System") "currentTimeMillis")))
  (if (> (- currentTime self.startTime) delay)
    (do
      (set self.startTime currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTime [self currentTime]
  (if (> (- currentTime self.startTime) self.delay)
    (do
      (set self.startTime currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeWithoutReset [self currentTime]
  (if (> (- currentTime self.startTime) self.delay)
    (do
      true)
    (do
      false)))
(fn TimeDelayHelper.isTimeSince [self delay currentTime]
  (if (> (- currentTime self.startTime) self.delay)
    (do
      (set self.startTime currentTime)
      true)
    (do
      false)))
(fn TimeDelayHelper.getElapsedTNT [self]
  (- ((. (require "java.lang.System") "currentTimeMillis")) self.startTime))
(fn TimeDelayHelper.getElapsed [self currentTime]
  (- currentTime self.startTime))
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
  (set self.startTime startTime))
(fn TimeDelayHelper.getStartTime [self]
  self.startTime)
(fn TimeDelayHelper.setStartTimeTNT [self]
  (set self.startTime ((. (require "java.lang.System") "currentTimeMillis"))))
(fn TimeDelayHelper.pause [self]
  (set self.elapsedTimeAtPause (self:getElapsedTNT))
  (set self.startTime (. (require "java.lang.Long") "MAX_VALUE")))
(fn TimeDelayHelper.resume [self]
  (if (not (rawequal self.elapsedTimeAtPause (. (require "java.lang.Long") "MIN_VALUE")))
    (do
      (set self.startTime (+ ((. (require "java.lang.System") "currentTimeMillis")) self.elapsedTimeAtPause))
      (set self.elapsedTimeAtPause (. (require "java.lang.Long") "MIN_VALUE"))
      (self:setStartTimeTNT)
      true)
    (do
      false)))
(fn TimeDelayHelper.toStringAt [self currentTime]
  (var elapsed (self:getElapsed currentTime))
  (if (> elapsed 0)
    (do
      (var commonLabels (CommonLabels.getInstance))
      (var elapsedAsString (tostring elapsed))
      (tostring (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.START) "appendlong" self.startTime) "append" commonLabels.CURRENT) "appendlong" currentTime) "append" commonLabels.ELAPSED) "append" elapsedAsString)))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(fn TimeDelayHelper.toString [self]
  (var currentTime ((. (require "java.lang.System") "currentTimeMillis")))
  (var elapsed (self:getElapsed currentTime))
  (if (> elapsed 0)
    (do
      (var commonLabels (CommonLabels.getInstance))
      (var elapsedAsString (tostring elapsed))
      (tostring (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.START) "appendlong" self.startTime) "append" commonLabels.CURRENT) "appendlong" currentTime) "append" commonLabels.ELAPSED) "append" elapsedAsString)))
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(do
  (set TimeDelayHelper.__tostring (fn [self]
      (self:toString))))
TimeDelayHelper

