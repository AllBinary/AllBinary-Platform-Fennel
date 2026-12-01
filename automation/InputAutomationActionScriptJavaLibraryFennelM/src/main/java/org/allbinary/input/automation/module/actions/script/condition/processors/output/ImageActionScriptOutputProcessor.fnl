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
(var ImageActionScriptOutputProcessor {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor" ImageActionScriptOutputProcessor)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var InputImageIOInterfaceFactory (java_lazy "org.allbinary.input.media.image.InputImageIOInterfaceFactory"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageIOInterface (java_lazy "org.allbinary.media.image.io.ImageIOInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageActionScriptOutputInterface (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface"))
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
(set ImageActionScriptOutputProcessor.__index ImageActionScriptOutputProcessor)
(set ImageActionScriptOutputProcessor.className "ImageActionScriptOutputProcessor")
(set ImageActionScriptOutputProcessor.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor")
(fn ImageActionScriptOutputProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ImageActionScriptOutputProcessor._jinit [self]
  (ImageActionScriptOutputProcessor._init_fields self)
  self)
(fn ImageActionScriptOutputProcessor.new [...]
  (var self (setmetatable {} ImageActionScriptOutputProcessor))
  (ImageActionScriptOutputProcessor._jinit self ...)
  self)
(fn ImageActionScriptOutputProcessor.process [imageActionScriptOutputInterface frame]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Start - Processing at: ") ((. (require "allbinary_java") "to_string") (tostring imageActionScriptOutputInterface))) "ImageActionScriptOutputProcessor" commonStrings.PROCESS)
  (var imageTypes (imageActionScriptOutputInterface:getImageTypes))
  (var vector (imageTypes:getVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var imageType (vector:get index))
    (var imageIOInterface (InputImageIOInterfaceFactory.getInstance imageType))
    (imageIOInterface:save frame)))
ImageActionScriptOutputProcessor

