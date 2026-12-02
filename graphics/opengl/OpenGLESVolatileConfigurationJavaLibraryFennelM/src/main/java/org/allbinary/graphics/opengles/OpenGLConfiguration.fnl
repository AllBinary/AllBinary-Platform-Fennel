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
(var OpenGLConfiguration {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLConfiguration" OpenGLConfiguration)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var OpenGLFeature (java_lazy "org.allbinary.graphics.opengles.OpenGLFeature"))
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
(set OpenGLConfiguration.__index OpenGLConfiguration)
(set OpenGLConfiguration.className "OpenGLConfiguration")
(set OpenGLConfiguration.javaClassName "org.allbinary.graphics.opengles.OpenGLConfiguration")
(fn OpenGLConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.opengl false)
  (set self.type (. (OpenGLFeatureFactory.getInstance) "OPENGL_AS_GAME_THREAD"))
  (set self.imageColor (. (OpenGLFeatureFactory.getInstance) "IMAGE_COLOR_DEPTH_4444"))
  (set self.color (. (OpenGLFeatureFactory.getInstance) "IMAGE_COLOR_DEPTH_4444"))
  (set self.versionSelector (. (OpenGLFeatureFactory.getInstance) "OPENGL_AUTO_SELECT")))
(fn OpenGLConfiguration.getInstance []
  (if (rawequal OpenGLConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set OpenGLConfiguration.instance_f (OpenGLConfiguration.new))))
  OpenGLConfiguration.instance_f)
(fn OpenGLConfiguration._jinit [self]
  (OpenGLConfiguration._init_fields self)
  self)
(fn OpenGLConfiguration.new [...]
  (var self (setmetatable {} OpenGLConfiguration))
  (OpenGLConfiguration._jinit self ...)
  self)
(fn OpenGLConfiguration.write [self] nil)
(fn OpenGLConfiguration.init [self]
  (var features (Features.getInstance))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (MainFeatureFactory.getInstance) "STATIC"))
    (do
      (if (self:isOpenGL)
        (do
          (if (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))))
            (do
              (self.logUtil:putF "Turning on OpenGL" self self.commonStrings.INIT)
              (features:addDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Using OpenGL Type Feature: ") ((. (require "allbinary_java") "to_string") (self:getType))) self self.commonStrings.INIT)
              (features:addDefault (self:getType))
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Using OpenGL ImageColor Feature: ") ((. (require "allbinary_java") "to_string") (self:getImageColor))) self self.commonStrings.INIT)
              (features:addDefault (self:getImageColor))
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Using OpenGL Color Feature: ") ((. (require "allbinary_java") "to_string") (self:getColor))) self self.commonStrings.INIT)
              (features:addDefault (self:getColor))
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Using OpenGL Version Selector Feature: ") ((. (require "allbinary_java") "to_string") (self:getVersionSelector))) self self.commonStrings.INIT)
              (features:addDefault (self:getVersionSelector)))))
        (do
          (self.logUtil:putF "OpenGL is Off" self self.commonStrings.INIT))))
    (do
      (if (and (self:isOpenGL) (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
        (do
          (PreLogUtil.put "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)" self self.commonStrings.INIT)))))
  (PreLogUtil.put (tostring self) self self.commonStrings.INIT)
  (values))
(fn OpenGLConfiguration.update [self gameFeature colorLocked]
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (var modified false)
  (if (rawequal gameFeature openGLFeatureFactory.OPENGL)
    (do
      (if (features:isFeature gameFeature)
        (do
          (if (not (pick-values 1 (self:isOpenGL)))
            (do
              (self:setOpenGL true)
              (set modified true))))
        (do
          (if (self:isOpenGL)
            (do
              (self:setOpenGL false)
              (set modified true)))))))
  (if (or (rawequal gameFeature openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) (rawequal gameFeature openGLFeatureFactory.OPENGL_AS_GAME_THREAD))
    (do
      (if (features:isFeature gameFeature)
        (do
          (if (not (rawequal gameFeature (self:getType)))
            (do
              (self:setType gameFeature)
              (set modified true)))))))
  (if (or (or (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))
    (do
      (if (features:isFeature gameFeature)
        (do
          (if (not (rawequal (self:getImageColor) gameFeature))
            (do
              (self:setImageColor gameFeature)
              (if colorLocked
                (do
                  (if (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
                    (do
                      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)
                    (do
                      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) (rawequal gameFeature openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
                    (do
                      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)))))
              (set modified true)))))))
  (if (or (or (rawequal gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) (rawequal gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) (rawequal gameFeature openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))
    (do
      (if (features:isFeature gameFeature)
        (do
          (if (not (rawequal (self:getColor) gameFeature))
            (do
              (self:setColor gameFeature)
              (set modified true)))))))
  (if (or (rawequal gameFeature openGLFeatureFactory.OPENGL_AUTO_SELECT) (rawequal gameFeature openGLFeatureFactory.OPENGL_MINIMUM))
    (do
      (if (features:isFeature gameFeature)
        (do
          (self:setVersionSelector gameFeature)))
      (set modified true))))
(fn OpenGLConfiguration.setOpenGL [self opengl]
  (set self.opengl opengl))
(fn OpenGLConfiguration.isOpenGL [self]
  self.opengl)
(fn OpenGLConfiguration.setImageColor [self imageColor]
  (set self.imageColor imageColor))
(fn OpenGLConfiguration.getImageColor [self]
  self.imageColor)
(fn OpenGLConfiguration.setColor [self color]
  (set self.color color))
(fn OpenGLConfiguration.getColor [self]
  self.color)
(fn OpenGLConfiguration.setVersionSelector [self versionSelector]
  (set self.versionSelector versionSelector))
(fn OpenGLConfiguration.getVersionSelector [self]
  self.versionSelector)
(fn OpenGLConfiguration.setType [self type]
  (set self.type type))
(fn OpenGLConfiguration.getType [self]
  self.type)
(fn OpenGLConfiguration.toString [self]
  (var stringBuffer (StringMaker.new))
  (var stringUtil (StringUtil.getInstance))
  (stringBuffer:append " isOpenGL: ")
  (stringBuffer:appendboolean (self:isOpenGL))
  (stringBuffer:append " VersionSelector: ")
  (stringBuffer:append (stringUtil:toString (self:getVersionSelector)))
  (stringBuffer:append " Type: ")
  (stringBuffer:append (stringUtil:toString (self:getType)))
  (stringBuffer:append " Image Color: ")
  (stringBuffer:append (stringUtil:toString (self:getImageColor)))
  (stringBuffer:append " Color: ")
  (stringBuffer:append (stringUtil:toString (self:getColor)))
  (tostring stringBuffer))
(do
  (set OpenGLConfiguration.__tostring (fn [self]
      (self:toString))))
(set OpenGLConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
OpenGLConfiguration

