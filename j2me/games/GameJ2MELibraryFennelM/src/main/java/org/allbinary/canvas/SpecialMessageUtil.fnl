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
;; package org.allbinary.canvas
(var SpecialMessageUtil {})
(tset package.loaded "org.allbinary.canvas.SpecialMessageUtil" SpecialMessageUtil)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Memory (java_lazy "org.allbinary.system.Memory"))
(var GameStatisticsFactory (java_lazy "org.allbinary.canvas.GameStatisticsFactory"))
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
(set SpecialMessageUtil.__index SpecialMessageUtil)
(set SpecialMessageUtil.className "SpecialMessageUtil")
(set SpecialMessageUtil.javaClassName "org.allbinary.canvas.SpecialMessageUtil")
(fn SpecialMessageUtil._jinit [self]
  self)
(fn SpecialMessageUtil.new []
  (SpecialMessageUtil._jinit (setmetatable {} SpecialMessageUtil)))
(fn SpecialMessageUtil.getInstance []
  SpecialMessageUtil.SINGLETON)
(fn SpecialMessageUtil.get [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (Memory.getInfo))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (tostring (GameStatisticsFactory.getInstance)))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append " Option: ")
  (if (: (Features.getInstance) "isDefault" (. (OpenGLFeatureFactory.getInstance) "OPENGL_AUTO_SELECT"))
    (do
      (stringBuffer:append (: (. (OpenGLFeatureFactory.getInstance) "OPENGL_AUTO_SELECT") "getName")))
    (do
      (stringBuffer:append (: (. (OpenGLFeatureFactory.getInstance) "OPENGL_MINIMUM") "getName"))))
  (tostring stringBuffer))
(set SpecialMessageUtil.SINGLETON (SpecialMessageUtil.new))
SpecialMessageUtil

