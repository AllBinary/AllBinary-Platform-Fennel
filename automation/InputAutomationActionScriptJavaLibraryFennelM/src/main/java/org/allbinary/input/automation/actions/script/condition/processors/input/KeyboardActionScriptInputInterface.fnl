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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var KeyboardActionScriptInputInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface" KeyboardActionScriptInputInterface)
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
(var ProfileActionScriptInputInterface (require "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface"))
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
(set KeyboardActionScriptInputInterface.__index KeyboardActionScriptInputInterface)
(set KeyboardActionScriptInputInterface.className "KeyboardActionScriptInputInterface")
(set KeyboardActionScriptInputInterface.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface")
(setmetatable KeyboardActionScriptInputInterface {"__index" ProfileActionScriptInputInterface})
(do
  (set KeyboardActionScriptInputInterface.java_interfaces (fn []
      [ProfileActionScriptInputInterface])))
(fn KeyboardActionScriptInputInterface.getDelayBetweenKeys [self]
  (error "abstract method getDelayBetweenKeys")
  (values))
(fn KeyboardActionScriptInputInterface.getKeyArray [self]
  (error "abstract method getKeyArray")
  (values))
(fn KeyboardActionScriptInputInterface.isPress [self]
  (error "abstract method isPress")
  (values))
(fn KeyboardActionScriptInputInterface.isRelease [self]
  (error "abstract method isRelease")
  (values))
(fn KeyboardActionScriptInputInterface.isNormal [self]
  (error "abstract method isNormal")
  (values))
(fn KeyboardActionScriptInputInterface.setPress [self press]
  (error "abstract method setPress")
  (values))
(fn KeyboardActionScriptInputInterface.setRelease [self release]
  (error "abstract method setRelease")
  (values))
(fn KeyboardActionScriptInputInterface.setNormal [self]
  (error "abstract method setNormal")
  (values))
(fn KeyboardActionScriptInputInterface.getText [self]
  (error "abstract method getText")
  (values))
(fn KeyboardActionScriptInputInterface.setText [self text]
  (error "abstract method setText")
  (values))
(fn KeyboardActionScriptInputInterface.log [self]
  (error "abstract method log")
  (values))
KeyboardActionScriptInputInterface

