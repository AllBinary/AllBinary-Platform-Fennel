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
;; package org.allbinary.business.installer
(var Portion {})
(tset package.loaded "org.allbinary.business.installer.Portion" Portion)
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
(var HashMap (java_lazy "java.util.HashMap"))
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
(set Portion.__index Portion)
(set Portion.className "Portion")
(set Portion.javaClassName "org.allbinary.business.installer.Portion")
(fn Portion._init_fields [self]
  (if (= self.current nil)
    (do
      (set self.current nil)))
  (if (= self.total nil)
    (do
      (set self.total nil))))
(fn Portion._jinit [self hashMap]
  (Portion._init_fields self)
  (set self.current (hashMap:get "current"))
  (set self.total (hashMap:get "total"))
  self)
(fn Portion.new [...]
  (var self (setmetatable {} Portion))
  (Portion._jinit self ...)
  self)
(fn Portion.getCurrent [self]
  self.current)
(fn Portion.getTotal [self]
  self.total)
Portion

