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
(var ImageActionScriptOutputData {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData" ImageActionScriptOutputData)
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
(set ImageActionScriptOutputData.__index ImageActionScriptOutputData)
(set ImageActionScriptOutputData.className "ImageActionScriptOutputData")
(set ImageActionScriptOutputData.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData")
(fn ImageActionScriptOutputData._jinit [self]
  self)
(fn ImageActionScriptOutputData.new [...]
  (var self (setmetatable {} ImageActionScriptOutputData))
  (ImageActionScriptOutputData._jinit self ...)
  self)
(set ImageActionScriptOutputData.NAME "IMAGE_ACTION_OUTPUT_NAME")
(set ImageActionScriptOutputData.SAVE "SAVE_IMAGE_ACTION_OUTPUT_NAME")
(set ImageActionScriptOutputData.DISPLAY "DISPLAY_IMAGE_ACTION_OUTPUT_NAME")
(set ImageActionScriptOutputData.TYPE "TYPE_IMAGE_ACTION_OUTPUT_NAME")
(set ImageActionScriptOutputData.TYPES "TYPES_IMAGE_ACTION_OUTPUT_NAME")
ImageActionScriptOutputData

