;; 
;; To change this license header, choose License Headers in Project Properties.
;; To change this template file, choose Tools | Templates
;; and open the template in the editor.
;; Generated Code Do Not Modify
;; package org.allbinary.input.motion.button
(var TouchButtonResource {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonResource" TouchButtonResource)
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
(set TouchButtonResource.__index TouchButtonResource)
(set TouchButtonResource.className "TouchButtonResource")
(set TouchButtonResource.javaClassName "org.allbinary.input.motion.button.TouchButtonResource")
(fn TouchButtonResource._init_fields [self]
  (if (= self.RESOURCE nil)
    (do
      (set self.RESOURCE nil)))
  (if (= self.HINT nil)
    (do
      (set self.HINT nil))))
(fn TouchButtonResource._jinit [self resource hint]
  (TouchButtonResource._init_fields self)
  (set self.RESOURCE resource)
  (set self.HINT hint)
  self)
(fn TouchButtonResource.new [...]
  (var self (setmetatable {} TouchButtonResource))
  (TouchButtonResource._jinit self ...)
  self)
TouchButtonResource

