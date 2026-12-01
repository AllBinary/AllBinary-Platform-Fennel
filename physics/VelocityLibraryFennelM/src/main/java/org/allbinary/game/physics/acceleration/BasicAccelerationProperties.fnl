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
;; package org.allbinary.game.physics.acceleration
(var BasicAccelerationProperties {})
(tset package.loaded "org.allbinary.game.physics.acceleration.BasicAccelerationProperties" BasicAccelerationProperties)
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
(set BasicAccelerationProperties.__index BasicAccelerationProperties)
(set BasicAccelerationProperties.className "BasicAccelerationProperties")
(set BasicAccelerationProperties.javaClassName "org.allbinary.game.physics.acceleration.BasicAccelerationProperties")
(fn BasicAccelerationProperties._init_fields [self]
  (if (= self.forward_f nil)
    (do
      (set self.forward_f 0)))
  (if (= self.reverse nil)
    (do
      (set self.reverse 0))))
(fn BasicAccelerationProperties._jinit [self forward reverse]
  (BasicAccelerationProperties._init_fields self)
  (self:setForward forward)
  (self:setReverse reverse)
  self)
(fn BasicAccelerationProperties.new [...]
  (var self (setmetatable {} BasicAccelerationProperties))
  (BasicAccelerationProperties._jinit self ...)
  self)
(fn BasicAccelerationProperties.setReverse [self reverse]
  (set self.reverse reverse))
(fn BasicAccelerationProperties.getReverse [self]
  self.reverse)
(fn BasicAccelerationProperties.setForward [self forward]
  (set self.forward_f forward))
(fn BasicAccelerationProperties.getForward [self]
  self.forward_f)
BasicAccelerationProperties

