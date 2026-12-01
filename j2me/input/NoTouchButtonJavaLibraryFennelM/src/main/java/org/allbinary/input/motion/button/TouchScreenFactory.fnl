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
;; package org.allbinary.input.motion.button
(var TouchScreenFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchScreenFactory" TouchScreenFactory)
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
(var TouchScreenTypesFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenTypesFactory"))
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
(set TouchScreenFactory.__index TouchScreenFactory)
(set TouchScreenFactory.className "TouchScreenFactory")
(set TouchScreenFactory.javaClassName "org.allbinary.input.motion.button.TouchScreenFactory")
(fn TouchScreenFactory._init_fields [self]
  (if (= self.multiTouch nil)
    (do
      (set self.multiTouch false)))
  (if (= self.touch nil)
    (do
      (set self.touch false)))
  (set self.touchScreenType (. (TouchScreenTypesFactory.getInstance) "NOTOUCH")))
(fn TouchScreenFactory._jinit [self]
  (TouchScreenFactory._init_fields self)
  self)
(fn TouchScreenFactory.new [...]
  (var self (setmetatable {} TouchScreenFactory))
  (TouchScreenFactory._jinit self ...)
  self)
(fn TouchScreenFactory.getInstance []
  TouchScreenFactory.SINGLETON)
(fn TouchScreenFactory.isMultiTouch [self]
  self.multiTouch)
(fn TouchScreenFactory.setTouch [self touch] nil)
(fn TouchScreenFactory.isTouch [self]
  self.touch)
(fn TouchScreenFactory.getTouchScreenType [self]
  self.touchScreenType)
(set TouchScreenFactory.SINGLETON (TouchScreenFactory.new))
TouchScreenFactory

