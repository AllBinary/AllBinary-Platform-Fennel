;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.logic
(var ABSystemWrapper {})
(tset package.loaded "org.allbinary.logic.ABSystemWrapper" ABSystemWrapper)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(set ABSystemWrapper.__index ABSystemWrapper)
(set ABSystemWrapper.className "ABSystemWrapper")
(set ABSystemWrapper.javaClassName "org.allbinary.logic.ABSystemWrapper")
(fn ABSystemWrapper._jinit [self]
  self)
(fn ABSystemWrapper.new []
  (ABSystemWrapper._jinit (setmetatable {} ABSystemWrapper)))
(fn ABSystemWrapper.getInstance []
  ABSystemWrapper.instance_f)
(fn ABSystemWrapper.arraycopy [self src srcPos dest destPos length_jf]
  (table.move src (+ srcPos 1) (+ srcPos length_jf) (+ destPos 1) dest)
  (values))
(fn ABSystemWrapper.currentTimeMillis [self]
  ((. (require "java.lang.System") "currentTimeMillis")))
(set ABSystemWrapper.instance_f (ABSystemWrapper.new))
ABSystemWrapper

