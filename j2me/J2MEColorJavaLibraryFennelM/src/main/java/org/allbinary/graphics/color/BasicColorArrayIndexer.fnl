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
;; package org.allbinary.graphics.color
(var BasicColorArrayIndexer {})
(tset package.loaded "org.allbinary.graphics.color.BasicColorArrayIndexer" BasicColorArrayIndexer)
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
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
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
(set BasicColorArrayIndexer.__index BasicColorArrayIndexer)
(set BasicColorArrayIndexer.className "BasicColorArrayIndexer")
(set BasicColorArrayIndexer.javaClassName "org.allbinary.graphics.color.BasicColorArrayIndexer")
(fn BasicColorArrayIndexer._init_fields [self]
  (if (= self.basicColorArray nil)
    (do
      (set self.basicColorArray nil)))
  (if (= self.circularIndexUtil nil)
    (do
      (set self.circularIndexUtil nil))))
(fn BasicColorArrayIndexer._jinit [self basicColorArray]
  (BasicColorArrayIndexer._init_fields self)
  (set self.basicColorArray basicColorArray)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance (or self.basicColorArray.n (length self.basicColorArray))))
  self)
(fn BasicColorArrayIndexer.new [...]
  (var self (setmetatable {} BasicColorArrayIndexer))
  (BasicColorArrayIndexer._jinit self ...)
  self)
(fn BasicColorArrayIndexer.next [self]
  (self.circularIndexUtil:next)
  (values))
(fn BasicColorArrayIndexer.get [self]
  (. self.basicColorArray (+ (self.circularIndexUtil:getIndex) 1)))
(fn BasicColorArrayIndexer.getBasicColorArray [self]
  self.basicColorArray)
BasicColorArrayIndexer

