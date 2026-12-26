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
(var Calendar (java_lazy "java.util.Calendar"))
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
  (var year (- (band (+ (+ (calendar:get Calendar.YEAR) ((. (require "allbinary_java") "number_value") yearsString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var month (- (band (+ (+ (calendar:get Calendar.MONTH) ((. (require "allbinary_java") "number_value") monthsString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var day (- (band (+ (+ (calendar:get Calendar.DAY_OF_MONTH) ((. (require "allbinary_java") "number_value") daysString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var hour (- (band (+ (+ (calendar:get Calendar.HOUR) ((. (require "allbinary_java") "number_value") hoursString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var minute (- (band (+ (+ (calendar:get Calendar.MINUTE) ((. (require "allbinary_java") "number_value") minutesString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var second (- (band (+ (+ (calendar:get Calendar.SECOND) ((. (require "allbinary_java") "number_value") secondsString "intValue")) 0x80000000) 0xFFFFFFFF) 0x80000000))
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

