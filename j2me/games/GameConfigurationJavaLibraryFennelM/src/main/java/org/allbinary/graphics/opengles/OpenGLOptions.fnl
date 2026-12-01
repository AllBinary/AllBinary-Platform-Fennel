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
;; package org.allbinary.graphics.opengles
(var OpenGLOptions {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLOptions" OpenGLOptions)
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
(var GameFeatureChoiceGroups (java_lazy "org.allbinary.game.configuration.feature.GameFeatureChoiceGroups"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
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
(set OpenGLOptions.__index OpenGLOptions)
(set OpenGLOptions.className "OpenGLOptions")
(set OpenGLOptions.javaClassName "org.allbinary.graphics.opengles.OpenGLOptions")
(fn OpenGLOptions._jinit [self]
  self)
(fn OpenGLOptions.new []
  (OpenGLOptions._jinit (setmetatable {} OpenGLOptions)))
(fn OpenGLOptions.init [self]
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (: (Features.getInstance) "isFeature" openGLFeatureFactory.OPENGL_OPTIONS)
    (do
      (var openGLMultipleList (BasicArrayListD.new))
      (openGLMultipleList:add openGLFeatureFactory.OPENGL)
      (: (GameFeatureChoiceGroups.getMultipleInstance) "add" "OpenGL (Complete Restart)" openGLMultipleList)
      (var openGLVersionSelectorMultipleList (BasicArrayListD.new))
      (openGLVersionSelectorMultipleList:add openGLFeatureFactory.OPENGL_AUTO_SELECT)
      (openGLVersionSelectorMultipleList:add openGLFeatureFactory.OPENGL_MINIMUM)
      (: (GameFeatureChoiceGroups.getExclusiveInstance) "add" "OpenGL Version Selector" openGLVersionSelectorMultipleList)
      (var openGLImageColorMultipleList (BasicArrayListD.new))
      (openGLImageColorMultipleList:add openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
      (openGLImageColorMultipleList:add openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
      (: (GameFeatureChoiceGroups.getExclusiveInstance) "add" "OpenGL Image Color RGBA" openGLImageColorMultipleList))))
OpenGLOptions

