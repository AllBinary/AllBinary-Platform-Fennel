;; Generated Code Do Not Modify
;; package org.allbinary.time
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TimeTypeTest {})
(tset package.loaded "org.allbinary.time.TimeTypeTest" TimeTypeTest)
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
(var Assertions (java_lazy "org.junit.jupiter.api.Assertions"))
(var DisplayName (java_lazy "org.junit.jupiter.api.DisplayName"))
(var Test (java_lazy "org.junit.jupiter.api.Test"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_19 false)
        (var jf_val_19 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set TimeTypeTest.__index TimeTypeTest)
(set TimeTypeTest.className "TimeTypeTest")
(set TimeTypeTest.javaClassName "org.allbinary.time.TimeTypeTest")
(var TestableTimeTypeUtil {})
(set TestableTimeTypeUtil.__index TestableTimeTypeUtil)
(set TestableTimeTypeUtil.className "TestableTimeTypeUtil")
(set TestableTimeTypeUtil.javaClassName "org.allbinary.time.TimeTypeTest$TestableTimeTypeUtil")
(setmetatable TestableTimeTypeUtil {"__index" TimeTypeUtil})
(set TimeTypeTest.TestableTimeTypeUtil TestableTimeTypeUtil)
(fn TestableTimeTypeUtil._init_fields [self]
  (if (= self.hour_pTestableTimeTypeUtil nil)
    (do
      (set self.hour_pTestableTimeTypeUtil 0))))
(fn TestableTimeTypeUtil._jinit [self hour]
  (java_super_init TimeTypeUtil self)
  (TestableTimeTypeUtil._init_fields self)
  (set self.hour_pTestableTimeTypeUtil hour)
  self)
(fn TestableTimeTypeUtil.new [...]
  (var self (setmetatable {} TestableTimeTypeUtil))
  (TestableTimeTypeUtil._jinit self ...)
  self)
(fn TestableTimeTypeUtil.getHourOfDay [self]
  self.hour_pTestableTimeTypeUtil)
(java_overload TestableTimeTypeUtil "getHourOfDay" 0 nil "")
(fn TimeTypeTest._jinit [self]
  self)
(fn TimeTypeTest.new []
  (TimeTypeTest._jinit (setmetatable {} TimeTypeTest)))
(fn TimeTypeTest.millisForHourLocal [hour]
  (var cal (Calendar.getInstance))
  (: cal "set" Calendar.HOUR_OF_DAY hour)
  (: cal "set" Calendar.MINUTE 0)
  (: cal "set" Calendar.SECOND 0)
  (: cal "set" Calendar.MILLISECOND 0)
  (cal:getTimeInMillis))
(fn TimeTypeTest.isNight_returnsTrue_for_hours_less_than_6 [self]
  (each [java_i_N66160 h ((. (require "allbinary_java") "each") {"jt" "I" 1 0 2 1 3 2 4 3 5 4 6 5})]
    (var util (TestableTimeTypeUtil.new h))
    (Assertions.assertTrue (util:isNight) (.. "Expected night for hour=" ((. (require "allbinary_java") "to_string") h)))))
(fn TimeTypeTest.isNight_returnsTrue_for_hours_greater_than_18 [self]
  (each [java_i_N66382 h ((. (require "allbinary_java") "each") {"jt" "I" 1 19 2 20 3 21 4 22 5 23})]
    (var util (TestableTimeTypeUtil.new h))
    (Assertions.assertTrue (util:isNight) (.. "Expected night for hour=" ((. (require "allbinary_java") "to_string") h)))))
(fn TimeTypeTest.isNight_returnsFalse_for_boundary_hours_6_and_18 [self]
  (each [java_i_N66600 h ((. (require "allbinary_java") "each") {"jt" "I" 1 6 2 18})]
    (var util (TestableTimeTypeUtil.new h))
    (Assertions.assertFalse (util:isNight) (.. "Expected day for boundary hour=" ((. (require "allbinary_java") "to_string") h)))))
(fn TimeTypeTest.getNightOrDay_returns_expected_label [self]
  (var nightUtil (TestableTimeTypeUtil.new 0))
  (Assertions.assertEquals nightUtil.NIGHT (nightUtil:getNightOrDay))
  (var dayUtil (TestableTimeTypeUtil.new 12))
  (Assertions.assertEquals dayUtil.DAY (dayUtil:getNightOrDay))
  (values))
(fn TimeTypeTest.getHourOfDay_long_converts_epoch_to_local_hour [self]
  (var util (TimeTypeUtil.new))
  (each [java_i_N67088 h ((. (require "allbinary_java") "each") {"jt" "I" 1 0 2 6 3 12 4 18 5 23})]
    (var millis (TimeTypeTest.millisForHourLocal h))
    (Assertions.assertEquals h (util:getHourOfDay millis) (.. "Hour mismatch for h=" ((. (require "allbinary_java") "to_string") h)))))
(fn TimeTypeTest.isNight_long_expected_ranges [self]
  (var util (TimeTypeUtil.new))
  (each [java_i_N67364 h ((. (require "allbinary_java") "each") {"jt" "I" 1 0 2 1 3 2 4 3 5 4 6 5 7 19 8 20 9 21 10 22 11 23})]
    (var millis (TimeTypeTest.millisForHourLocal h))
    (Assertions.assertTrue (util:isNight millis) (.. "Expected night for hour=" ((. (require "allbinary_java") "to_string") h))))
  (each [java_i_N67580 h ((. (require "allbinary_java") "each") {"jt" "I" 1 6 2 7 3 12 4 18})]
    (var millis (TimeTypeTest.millisForHourLocal h))
    (Assertions.assertFalse (util:isNight millis) (.. "Expected day for hour=" ((. (require "allbinary_java") "to_string") h)))))
(fn TimeTypeTest.getNightOrDay_long_consistency [self]
  (var util (TimeTypeUtil.new))
  (var nightMillis (TimeTypeTest.millisForHourLocal 0))
  (var dayMillis (TimeTypeTest.millisForHourLocal 12))
  (Assertions.assertEquals util.NIGHT (util:getNightOrDay nightMillis))
  (Assertions.assertEquals util.DAY (util:getNightOrDay dayMillis))
  (values))
(fn TimeTypeTest.boundaries_day_for_long_based_api [self]
  (var util (TimeTypeUtil.new))
  (each [java_i_N68152 h ((. (require "allbinary_java") "each") {"jt" "I" 1 6 2 18})]
    (var millis (TimeTypeTest.millisForHourLocal h))
    (Assertions.assertFalse (util:isNight millis))
    (Assertions.assertEquals util.DAY (util:getNightOrDay millis))))
(fn TimeTypeTest.constants_accessible_and_stable [self]
  (var util (TimeTypeUtil.new))
  (Assertions.assertEquals "Night" util.NIGHT)
  (Assertions.assertEquals "Day" util.DAY)
  (values))
(fn TimeTypeTest.getInstance_returns_same_singleton [self]
  (var a (TimeTypeUtil.getInstance))
  (var b (TimeTypeUtil.getInstance))
  (Assertions.assertSame a b)
  (values))
TimeTypeTest

