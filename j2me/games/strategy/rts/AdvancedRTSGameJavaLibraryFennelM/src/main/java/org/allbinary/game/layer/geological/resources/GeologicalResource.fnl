;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.layer.geological.resources
(var GeologicalResource {})
(tset package.loaded "org.allbinary.game.layer.geological.resources.GeologicalResource" GeologicalResource)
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
(set GeologicalResource.__index GeologicalResource)
(set GeologicalResource.className "GeologicalResource")
(set GeologicalResource.javaClassName "org.allbinary.game.layer.geological.resources.GeologicalResource")
(fn GeologicalResource._init_fields [self]
  (if (= self.total nil)
    (do
      (set self.total 0)))
  (if (= self.initTotal nil)
    (do
      (set self.initTotal 0))))
(fn GeologicalResource._jinit [self initTotal]
  (GeologicalResource._init_fields self)
  (set self.initTotal initTotal)
  (self:init)
  self)
(fn GeologicalResource.new [...]
  (var self (setmetatable {} GeologicalResource))
  (GeologicalResource._jinit self ...)
  self)
(fn GeologicalResource.init [self]
  (self:setTotal self.initTotal)
  (values))
(fn GeologicalResource.add [self value]
  (var max (. (require "java.lang.Integer") "MAX_VALUE"))
  (if (> (+ (self:getTotal) value) max)
    (do
      (self:setTotal max))
    (do
      (self:setTotal (+ (self:getTotal) value)))))
(fn GeologicalResource.remove [self value]
  (if (< (- (self:getTotal) value) 0)
    (do
      (self:setTotal 0))
    (do
      (self:setTotal (- (self:getTotal) value)))))
(fn GeologicalResource.getTotal [self]
  self.total)
(fn GeologicalResource.setTotal [self total]
  (set self.total total))
GeologicalResource

