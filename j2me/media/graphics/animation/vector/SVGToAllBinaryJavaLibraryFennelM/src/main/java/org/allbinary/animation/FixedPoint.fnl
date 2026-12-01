;; Generated Code Do Not Modify
;; package org.allbinary.animation
(var FixedPoint {})
(tset package.loaded "org.allbinary.animation.FixedPoint" FixedPoint)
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
(set FixedPoint.__index FixedPoint)
(set FixedPoint.className "FixedPoint")
(set FixedPoint.javaClassName "org.allbinary.animation.FixedPoint")
(fn FixedPoint._init_fields [self]
  (set self.ONE (- (band (+ (lshift 1 (band 16 31)) 0x80000000) 0xffffffff) 0x80000000)))
(fn FixedPoint._jinit [self]
  (FixedPoint._init_fields self)
  self)
(fn FixedPoint.new []
  (FixedPoint._jinit (setmetatable {} FixedPoint)))
(fn FixedPoint.getInstance []
  FixedPoint.instance_f)
(fn FixedPoint.toFixed_j1_1 [self val]
  (java_int (* val 65536.0)))
(fn FixedPoint.toFixed_j1_2 [self val]
  (java_int (* val 65536.0)))
(fn FixedPoint.toFixed [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:toFixed_j1 ...))
    (do
      (error (.. "No method toFixed takes " (.. count " arguments")))
      (values))))
(set FixedPoint.toFixed__jdispatcher FixedPoint.toFixed)
(fn FixedPoint.toFixed_j1 [self ...]
  (var java_a1 ...)
  (if (and true (= (type java_a1) "number"))
    (do
      (FixedPoint.toFixed_j1_1 self ...))
    (do
      (FixedPoint.toFixed_j1_2 self ...))))
(fn FixedPoint.mul [self a b]
  (// (* a b) (lshift 1 16)))
(fn FixedPoint.div [self a b]
  (pick-values 1 (java_idiv (lshift a 16) b)))
(fn FixedPoint.toInt [self fixed]
  (// fixed (lshift 1 16)))
(set FixedPoint.instance_f (FixedPoint.new))
FixedPoint

