;; Generated Code Do Not Modify
;; package org.allbinary.time
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TimeTypeTest {})
(tset package.loaded "org.allbinary.time.TimeTypeTest" TimeTypeTest)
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
(var Assertions (java_lazy "org.junit.jupiter.api.Assertions"))
(var DisplayName (java_lazy "org.junit.jupiter.api.DisplayName"))
(var Test (java_lazy "org.junit.jupiter.api.Test"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
  (if (= self.hour nil)
    (do
      (set self.hour 0))))
(fn TestableTimeTypeUtil._jinit [self hour]
  (java_super_init TimeTypeUtil self)
  (TestableTimeTypeUtil._init_fields self)
  (set self.hour hour)
  self)
(fn TestableTimeTypeUtil.new [...]
  (var self (setmetatable {} TestableTimeTypeUtil))
  (TestableTimeTypeUtil._jinit self ...)
  self)
(fn TestableTimeTypeUtil.getHourOfDay [self]
  self.hour)
(java_overload TestableTimeTypeUtil "getHourOfDay" 0)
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
(fn TimeTypeTest.isNight_returnsTrue_for_hours_less_than_6 [self] nil)
(fn TimeTypeTest.isNight_returnsTrue_for_hours_greater_than_18 [self] nil)
(fn TimeTypeTest.isNight_returnsFalse_for_boundary_hours_6_and_18 [self] nil)
(fn TimeTypeTest.getNightOrDay_returns_expected_label [self]
  (var nightUtil (TestableTimeTypeUtil.new 0))
  (Assertions.assertEquals nightUtil.NIGHT (nightUtil:getNightOrDay))
  (var dayUtil (TestableTimeTypeUtil.new 12))
  (Assertions.assertEquals dayUtil.DAY (dayUtil:getNightOrDay))
  (values))
(fn TimeTypeTest.getHourOfDay_long_converts_epoch_to_local_hour [self]
  (var util (TimeTypeUtil.new)))
(fn TimeTypeTest.isNight_long_expected_ranges [self]
  (var util (TimeTypeUtil.new)))
(fn TimeTypeTest.getNightOrDay_long_consistency [self]
  (var util (TimeTypeUtil.new))
  (var nightMillis (TimeTypeTest.millisForHourLocal 0))
  (var dayMillis (TimeTypeTest.millisForHourLocal 12))
  (Assertions.assertEquals util.NIGHT (util:getNightOrDay nightMillis))
  (Assertions.assertEquals util.DAY (util:getNightOrDay dayMillis))
  (values))
(fn TimeTypeTest.boundaries_day_for_long_based_api [self]
  (var util (TimeTypeUtil.new)))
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

