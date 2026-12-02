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
;; package org.allbinary.logic.system.hardware.components.linux
(var Media {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.linux.Media" Media)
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
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var MediaInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.MediaInterface"))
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
(set Media.__index Media)
(set Media.className "Media")
(set Media.javaClassName "org.allbinary.logic.system.hardware.components.linux.Media")
(set Media.java_implements " HardwareComponentInterface MediaInterface ")
(do
  (set Media.java_interfaces (fn []
      [HardwareComponentInterface MediaInterface])))
(fn Media._init_fields [self]
  (if (= self.data nil)
    (do
      (set self.data nil))))
(fn Media._jinit [self data]
  (Media._init_fields self)
  (set self.data data)
  self)
(fn Media.new [...]
  (var self (setmetatable {} Media))
  (Media._jinit self ...)
  self)
(fn Media.compareTo [self componentInterface]
  true)
(fn Media.toString [self]
  self.data)
(do
  (set Media.__tostring (fn [self]
      (self:toString))))
Media

