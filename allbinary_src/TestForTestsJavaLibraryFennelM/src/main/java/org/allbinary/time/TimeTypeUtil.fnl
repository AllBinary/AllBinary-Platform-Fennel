;; Generated Code Do Not Modify
;; package org.allbinary.time
(var TimeTypeUtil {})
(tset package.loaded "org.allbinary.time.TimeTypeUtil" TimeTypeUtil)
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
(var TimeZone (java_lazy "java.util.TimeZone"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set TimeTypeUtil.__index TimeTypeUtil)
(set TimeTypeUtil.className "TimeTypeUtil")
(set TimeTypeUtil.javaClassName "org.allbinary.time.TimeTypeUtil")
(fn TimeTypeUtil._init_fields [self]
  (set self.NIGHT "Night")
  (set self.DAY "Day"))
(fn TimeTypeUtil._jinit [self]
  (TimeTypeUtil._init_fields self)
  self)
(fn TimeTypeUtil.new []
  (TimeTypeUtil._jinit (setmetatable {} TimeTypeUtil)))
(fn TimeTypeUtil.getInstance []
  TimeTypeUtil.instance_f)
(fn TimeTypeUtil.isNight_j0 [self]
  (var hoursOfDay (self:getHourOfDay))
  (or (< hoursOfDay 6) (> hoursOfDay 18)))
(fn TimeTypeUtil.getHourOfDay_j0 [self]
  (var calendar (Calendar.getInstance))
  (calendar:get Calendar.HOUR_OF_DAY))
(fn TimeTypeUtil.getNightOrDay_j0 [self]
  ((fn []
      (if (self:isNight)
        (do
          self.NIGHT)
        (do
          self.DAY)))))
(fn TimeTypeUtil.getHourOfDay_j1 [self timeInMillis]
  (var calendar (Calendar.getInstance))
  (calendar:setTimeInMillis timeInMillis)
  (calendar:get Calendar.HOUR_OF_DAY))
(fn TimeTypeUtil.getHourOfDay [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:getHourOfDay_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:getHourOfDay_j1 ...))
        (do
          (error (.. "No method getHourOfDay takes " (.. count " arguments")))
          (values))))))
(set TimeTypeUtil.getHourOfDay__jdispatcher TimeTypeUtil.getHourOfDay)
(fn TimeTypeUtil.isNight_j1 [self timeInMillis]
  (var hoursOfDay (self:getHourOfDay timeInMillis))
  (or (< hoursOfDay 6) (> hoursOfDay 18)))
(fn TimeTypeUtil.isNight [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:isNight_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:isNight_j1 ...))
        (do
          (error (.. "No method isNight takes " (.. count " arguments")))
          (values))))))
(set TimeTypeUtil.isNight__jdispatcher TimeTypeUtil.isNight)
(fn TimeTypeUtil.getNightOrDay_j1 [self timeInMillis]
  ((fn []
      (if (self:isNight timeInMillis)
        (do
          self.NIGHT)
        (do
          self.DAY)))))
(fn TimeTypeUtil.getNightOrDay [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:getNightOrDay_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:getNightOrDay_j1 ...))
        (do
          (error (.. "No method getNightOrDay takes " (.. count " arguments")))
          (values))))))
(set TimeTypeUtil.getNightOrDay__jdispatcher TimeTypeUtil.getNightOrDay)
(set TimeTypeUtil.instance_f (TimeTypeUtil.new))
TimeTypeUtil

