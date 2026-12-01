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
(var TimeUtil {})
(tset package.loaded "org.allbinary.time.TimeUtil" TimeUtil)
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
(var Calendar (java_lazy "java.util.Calendar"))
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
(set TimeUtil.__index TimeUtil)
(set TimeUtil.className "TimeUtil")
(set TimeUtil.javaClassName "org.allbinary.time.TimeUtil")
(fn TimeUtil._jinit [self]
  self)
(fn TimeUtil.new []
  (TimeUtil._jinit (setmetatable {} TimeUtil)))
(fn TimeUtil.getInstance []
  TimeUtil.instance_f)
(fn TimeUtil.setCalendar [self calendar yearString monthString dayString hourString]
  (var year ((. (require "allbinary_java") "number_value") yearString "intValue"))
  (var month ((. (require "allbinary_java") "number_value") monthString "intValue"))
  (var day ((. (require "allbinary_java") "number_value") dayString "intValue"))
  (var hour ((. (require "allbinary_java") "number_value") hourString "intValue"))
  (: calendar "set" year month day hour 0)
  (values))
(fn TimeUtil.setCalendarWithTime [self calendar yearString monthString dayString hourString minuteString secondString]
  (var year ((. (require "allbinary_java") "number_value") yearString "intValue"))
  (var month ((. (require "allbinary_java") "number_value") monthString "intValue"))
  (var day ((. (require "allbinary_java") "number_value") dayString "intValue"))
  (var hour ((. (require "allbinary_java") "number_value") hourString "intValue"))
  (var minute ((. (require "allbinary_java") "number_value") minuteString "intValue"))
  (var second ((. (require "allbinary_java") "number_value") secondString "intValue"))
  (: calendar "set" year month day hour minute second)
  (values))
(fn TimeUtil.setExpirationCalendar [self calendar yearsString monthsString daysString hoursString minutesString secondsString]
  (var year (+ (calendar:get Calendar.YEAR) ((. (require "allbinary_java") "number_value") yearsString "intValue")))
  (var month (+ (calendar:get Calendar.MONTH) ((. (require "allbinary_java") "number_value") monthsString "intValue")))
  (var day (+ (calendar:get Calendar.DAY_OF_MONTH) ((. (require "allbinary_java") "number_value") daysString "intValue")))
  (var hour (+ (calendar:get Calendar.HOUR) ((. (require "allbinary_java") "number_value") hoursString "intValue")))
  (var minute (+ (calendar:get Calendar.MINUTE) ((. (require "allbinary_java") "number_value") minutesString "intValue")))
  (var second (+ (calendar:get Calendar.SECOND) ((. (require "allbinary_java") "number_value") secondsString "intValue")))
  (: calendar "set" year month day hour minute second)
  (values))
(fn TimeUtil.getTotalTime [self yearString monthString dayString hourString minuteString secondString]
  (var time (TimeUtil.calendar:getTimeInMillis))
  (self:setExpirationCalendar TimeUtil.calendar yearString monthString dayString hourString minuteString secondString)
  (var timeDelta (TimeUtil.calendar:getTimeInMillis))
  (- timeDelta time))
(set TimeUtil.instance_f (TimeUtil.new))
(set TimeUtil.calendar (Calendar.getInstance))
TimeUtil

