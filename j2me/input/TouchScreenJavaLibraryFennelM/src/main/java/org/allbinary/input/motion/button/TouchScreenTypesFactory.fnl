;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.input.motion.button
(var TouchScreenTypesFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchScreenTypesFactory" TouchScreenTypesFactory)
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
(var TouchScreenType (java_lazy "org.allbinary.input.motion.button.TouchScreenType"))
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
(set TouchScreenTypesFactory.__index TouchScreenTypesFactory)
(set TouchScreenTypesFactory.className "TouchScreenTypesFactory")
(set TouchScreenTypesFactory.javaClassName "org.allbinary.input.motion.button.TouchScreenTypesFactory")
(fn TouchScreenTypesFactory._init_fields [self]
  (set self.FINGER (TouchScreenType.new "Finger"))
  (set self.NOTOUCH (TouchScreenType.new "No Touch"))
  (set self.STYLUS (TouchScreenType.new "Stylus"))
  (set self.UNDEFINED (TouchScreenType.new "Undefined")))
(fn TouchScreenTypesFactory._jinit [self]
  (TouchScreenTypesFactory._init_fields self)
  self)
(fn TouchScreenTypesFactory.new []
  (TouchScreenTypesFactory._jinit (setmetatable {} TouchScreenTypesFactory)))
(fn TouchScreenTypesFactory.getInstance []
  TouchScreenTypesFactory.instance_f)
(set TouchScreenTypesFactory.instance_f (TouchScreenTypesFactory.new))
TouchScreenTypesFactory

