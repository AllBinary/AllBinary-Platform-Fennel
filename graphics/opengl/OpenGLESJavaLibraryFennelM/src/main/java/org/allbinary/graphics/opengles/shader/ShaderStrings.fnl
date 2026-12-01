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
;; package org.allbinary.graphics.opengles.shader
(var ShaderStrings {})
(tset package.loaded "org.allbinary.graphics.opengles.shader.ShaderStrings" ShaderStrings)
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
(set ShaderStrings.__index ShaderStrings)
(set ShaderStrings.className "ShaderStrings")
(set ShaderStrings.javaClassName "org.allbinary.graphics.opengles.shader.ShaderStrings")
(fn ShaderStrings._init_fields [self]
  (set self.NO_PROGRAM_HANDLE "No program handle")
  (set self.UNIFORM_BLOCK_HANDLE "Uniform Block Handle: ")
  (set self.UNIFORM_HANDLE "Uniform Handle: ")
  (set self.UNIFORM_ATTRIBUTE_HANDLE "Uniform Attribute Handle: "))
(fn ShaderStrings._jinit [self]
  (ShaderStrings._init_fields self)
  self)
(fn ShaderStrings.new []
  (ShaderStrings._jinit (setmetatable {} ShaderStrings)))
(fn ShaderStrings.getInstance []
  ShaderStrings.instance_f)
(set ShaderStrings.instance_f (ShaderStrings.new))
ShaderStrings

