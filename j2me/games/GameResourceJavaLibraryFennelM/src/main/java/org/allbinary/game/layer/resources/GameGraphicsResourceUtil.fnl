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
;; package org.allbinary.game.layer.resources
(var GameGraphicsResourceUtil {})
(tset package.loaded "org.allbinary.game.layer.resources.GameGraphicsResourceUtil" GameGraphicsResourceUtil)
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
(var GraphicsFeature (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeature"))
(var GraphicsFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeatureFactory"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set GameGraphicsResourceUtil.__index GameGraphicsResourceUtil)
(set GameGraphicsResourceUtil.className "GameGraphicsResourceUtil")
(set GameGraphicsResourceUtil.javaClassName "org.allbinary.game.layer.resources.GameGraphicsResourceUtil")
(fn GameGraphicsResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.SPRITE "_sprite")
  (set self.QUARTER "_quarter")
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn GameGraphicsResourceUtil.getInstance []
  (if (rawequal GameGraphicsResourceUtil.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameGraphicsResourceUtil.instance_f (GameGraphicsResourceUtil.new))))
  GameGraphicsResourceUtil.instance_f)
(fn GameGraphicsResourceUtil._jinit [self]
  (GameGraphicsResourceUtil._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.name_f (self:getString)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  self)
(fn GameGraphicsResourceUtil.new [...]
  (var self (setmetatable {} GameGraphicsResourceUtil))
  (GameGraphicsResourceUtil._jinit self ...)
  self)
(fn GameGraphicsResourceUtil.getString [self]
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (var graphicsFeature graphicsFeatureFactory.NONE)
  (var features (Features.getInstance))
  (if (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) (features:isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) (features:isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) (features:isFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)
    (do
      (set graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)))
  (self:getStringForFeature graphicsFeature))
(fn GameGraphicsResourceUtil.getStringForFeature [self graphicsFeature]
  (var stringBuffer (StringMaker.new))
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (var features (Features.getInstance))
  (if (features:isFeature graphicsFeatureFactory.VECTOR_GRAPHICS)
    nil (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
    (do
      (if (or (rawequal graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) (rawequal graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))
        nil (rawequal graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
        (do
          (stringBuffer:append self.SPRITE)) (rawequal graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
        (do
          (stringBuffer:append self.QUARTER)
          (stringBuffer:append self.SPRITE))
        (do
          (error ((. (require "java.lang.Exception") "new") "None/Unknown Sub Image Resource Type Specified") 0)))) (: (OpenGLFeatureUtil.getInstance) "isAnyThreed")
    (do
      (stringBuffer:append (. (CanvasStrings.getInstance) "OBJ_MODEL")))
    (do
      (error ((. (require "java.lang.Exception") "new") "None/Unknown Main Image Resource Type Specified") 0)))
  (tostring stringBuffer))
(fn GameGraphicsResourceUtil.getName [self]
  self.name_f)
(set GameGraphicsResourceUtil.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameGraphicsResourceUtil

