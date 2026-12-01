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
(var FullScreenUtil {})
(tset package.loaded "org.allbinary.canvas.FullScreenUtil" FullScreenUtil)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var RunnableCanvas (java_lazy "org.allbinary.canvas.RunnableCanvas"))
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
(set FullScreenUtil.__index FullScreenUtil)
(set FullScreenUtil.className "FullScreenUtil")
(set FullScreenUtil.javaClassName "org.allbinary.canvas.FullScreenUtil")
(fn FullScreenUtil._jinit [self]
  self)
(fn FullScreenUtil.new []
  (FullScreenUtil._jinit (setmetatable {} FullScreenUtil)))
(fn FullScreenUtil.getInstance []
  FullScreenUtil.instance_f)
(fn FullScreenUtil.initOnRun [self fullScreenInterface commandListener]
  (: fullScreenInterface "waitOnNotify" 0)
  (if (not (rawequal commandListener nil))
    (do
      (self:init fullScreenInterface))))
(fn FullScreenUtil.init [self fullScreenInterface]
  (var mainFeatureFactory (MainFeatureFactory.getInstance))
  (var features (Features.getInstance))
  (if (features:isFeature mainFeatureFactory.FULL_SCREEN)
    (do
      (fullScreenInterface:setFullScreenMode true))
    (do
      (fullScreenInterface:setFullScreenMode false))))
(fn FullScreenUtil.isScreenChange [self isFullScreen]
  (var mainFeatureFactory (MainFeatureFactory.getInstance))
  (var features (Features.getInstance))
  (if (not (rawequal (features:isFeature mainFeatureFactory.FULL_SCREEN) isFullScreen))
    (do
      true)
    (do
      false)))
(fn FullScreenUtil.isScreenChangeCanvas [self fullScreenInterface]
  (self:isScreenChange (fullScreenInterface:isFullScreenMode)))
(set FullScreenUtil.instance_f (FullScreenUtil.new))
FullScreenUtil

