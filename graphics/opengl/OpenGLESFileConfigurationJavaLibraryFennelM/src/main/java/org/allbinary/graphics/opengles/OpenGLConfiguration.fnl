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
(var Closeable (java_lazy "java.io.Closeable"))
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var NullCloseable (java_lazy "org.allbinary.logic.io.NullCloseable"))
(var OpenGLFeature (java_lazy "org.allbinary.graphics.opengles.OpenGLFeature"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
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
(set OpenGLConfiguration.__index OpenGLConfiguration)
(set OpenGLConfiguration.className "OpenGLConfiguration")
(set OpenGLConfiguration.javaClassName "org.allbinary.graphics.opengles.OpenGLConfiguration")
(fn OpenGLConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.FILE "OpenGLConfiguration.dat")
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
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
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (FileFactory.getInstance) "isFile" self.FILE)
        (do
          (self:read))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
  self)
(fn OpenGLConfiguration.new [...]
  (var self (setmetatable {} OpenGLConfiguration))
  (OpenGLConfiguration._jinit self ...)
  self)
(fn OpenGLConfiguration.read [self]
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
  (var dataInputStream (DataInputStream.new fileInputStream))
  (var openGLValue (dataInputStream:readInt))
  (if (rawequal openGLValue 0)
    (do
      (self:setOpenGL false)) (rawequal openGLValue 1)
    (do
      (self:setOpenGL true))
    (do
      (error ((. (require "java.lang.Exception") "new") "Invalid OpenGL Setting") 0)))
  (var version (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil:compareTo version (openGLFeatureFactory.OPENGL_AUTO_SELECT:getName)) 0)
    (do
      (self:setVersionSelector openGLFeatureFactory.OPENGL_AUTO_SELECT)) (rawequal (self.tsUtil:compareTo version (openGLFeatureFactory.OPENGL_MINIMUM:getName)) 0)
    (do
      (self:setVersionSelector openGLFeatureFactory.OPENGL_MINIMUM))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "OpenGLConfiguration: Error reading version selector: ") ((. (require "allbinary_java") "to_string") version))) 0)))
  (var type (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil:compareTo type (openGLFeatureFactory.OPENGL_AS_GAME_THREAD:getName)) 0)
    (do
      (self:setType openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) (rawequal (self.tsUtil:compareTo type (openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName)) 0)
    (do
      (self:setType openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))
    (do
      (error ((. (require "java.lang.Exception") "new") "OpenGLConfiguration: Error reading image color") 0)))
  (var imageColor (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) (rawequal (self.tsUtil:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) (rawequal (self.tsUtil:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "OpenGLConfiguration: Error reading image color: ") ((. (require "allbinary_java") "to_string") imageColor))) 0)))
  (var color (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) (rawequal (self.tsUtil:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_565:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) (rawequal (self.tsUtil:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "OpenGLConfiguration: Error reading color: ") ((. (require "allbinary_java") "to_string") color))) 0)))
  (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Read Configuration: ") ((. (require "allbinary_java") "to_string") (tostring self))) self "read")
  (values))
(fn OpenGLConfiguration.write [self]
  (var closeable NullCloseable.NULL_CLOSEABLE)
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Write Configuration: ") ((. (require "allbinary_java") "to_string") (tostring self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
      (var dataOutputStream (AbDataOutputStream.new fileOutputStream))
      (set closeable dataOutputStream)
      (if (self:isOpenGL)
        (do
          (dataOutputStream:writeInt 1))
        (do
          (dataOutputStream:writeInt 0)))
      (dataOutputStream:writeUTF (: (self:getVersionSelector) "getName"))
      (dataOutputStream:writeUTF (: (self:getType) "getName"))
      (dataOutputStream:writeUTF (: (self:getImageColor) "getName"))
      (dataOutputStream:writeUTF (: (self:getColor) "getName"))
      (dataOutputStream:flush)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (do
    (: (StreamUtil.getInstance) "close" closeable)))
(fn OpenGLConfiguration.init [self]
  (var features (Features.getInstance))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (MainFeatureFactory.getInstance) "STATIC"))
    (do
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (if (self:isOpenGL)
        (do
          (if (or (or (features:isFeature openGLFeatureFactory.OPENGL_2D) (features:isFeature openGLFeatureFactory.OPENGL_3D)) (features:isFeature openGLFeatureFactory.OPENGL_2D_AND_3D))
            (do
              (if (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))))
                (do
                  (self.logUtil:putF "Turning on OpenGL as Default" self self.commonStrings.INIT)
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
              (self.logUtil:putF "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" self self.commonStrings.INIT))))
        (do
          (self.logUtil:putF "OpenGL is Off" self self.commonStrings.INIT))))
    (do
      (if (and (self:isOpenGL) (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
        (do
          (PreLogUtil.put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" self self.commonStrings.INIT)))))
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
      (set modified true)))
  (if modified
    (do
      (self:write))))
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

