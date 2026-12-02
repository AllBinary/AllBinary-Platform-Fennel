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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(var ImageActionScriptOutputInterface {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface" ImageActionScriptOutputInterface)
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
(var ProfileActionScriptOutputInterface (require "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputInterface"))
(var ImageTypes (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes"))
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
(set ImageActionScriptOutputInterface.__index ImageActionScriptOutputInterface)
(set ImageActionScriptOutputInterface.className "ImageActionScriptOutputInterface")
(set ImageActionScriptOutputInterface.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface")
(setmetatable ImageActionScriptOutputInterface {"__index" ProfileActionScriptOutputInterface})
(do
  (set ImageActionScriptOutputInterface.java_interfaces (fn []
      [ProfileActionScriptOutputInterface])))
(fn ImageActionScriptOutputInterface.getImageTypes [self]
  (error "abstract method getImageTypes")
  (values))
(fn ImageActionScriptOutputInterface.setImageTypes [self imageTypes]
  (error "abstract method setImageTypes")
  (values))
(fn ImageActionScriptOutputInterface.isSaved [self]
  (error "abstract method isSaved")
  (values))
(fn ImageActionScriptOutputInterface.setSaved [self saved]
  (error "abstract method setSaved")
  (values))
(fn ImageActionScriptOutputInterface.isDisplay [self]
  (error "abstract method isDisplay")
  (values))
(fn ImageActionScriptOutputInterface.setDisplay [self display]
  (error "abstract method setDisplay")
  (values))
(fn ImageActionScriptOutputInterface.log [self]
  (error "abstract method log")
  (values))
ImageActionScriptOutputInterface

