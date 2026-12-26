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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set OpenGLConfiguration.__index OpenGLConfiguration)
(set OpenGLConfiguration.className "OpenGLConfiguration")
(set OpenGLConfiguration.javaClassName "org.allbinary.graphics.opengles.OpenGLConfiguration")
(fn OpenGLConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.FILE_pOpenGLConfiguration "OpenGLConfiguration.dat")
  (set self.commonStrings_pOpenGLConfiguration (CommonStrings.getInstance))
  (set self.tsUtil_pOpenGLConfiguration (TsUtil.getInstance))
  (set self.opengl_pOpenGLConfiguration false)
  (set self.type_pOpenGLConfiguration (. (OpenGLFeatureFactory.getInstance) "OPENGL_AS_GAME_THREAD"))
  (set self.imageColor_pOpenGLConfiguration (. (OpenGLFeatureFactory.getInstance) "IMAGE_COLOR_DEPTH_4444"))
  (set self.color_pOpenGLConfiguration (. (OpenGLFeatureFactory.getInstance) "IMAGE_COLOR_DEPTH_4444"))
  (set self.versionSelector_pOpenGLConfiguration (. (OpenGLFeatureFactory.getInstance) "OPENGL_AUTO_SELECT")))
(fn OpenGLConfiguration.getInstance []
  (if (rawequal OpenGLConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set OpenGLConfiguration.instance_f (OpenGLConfiguration.new))))
  OpenGLConfiguration.instance_f)
(fn OpenGLConfiguration._jinit [self]
  (OpenGLConfiguration._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (FileFactory.getInstance) "isFile" self.FILE_pOpenGLConfiguration)
        (do
          (self:read))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pOpenGLConfiguration.EXCEPTION self self.commonStrings_pOpenGLConfiguration.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn OpenGLConfiguration.new [...]
  (var self (setmetatable {} OpenGLConfiguration))
  (OpenGLConfiguration._jinit self ...)
  self)
(fn OpenGLConfiguration.read [self]
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pOpenGLConfiguration))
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
  (if (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo version (openGLFeatureFactory.OPENGL_AUTO_SELECT:getName)) 0)
    (do
      (self:setVersionSelector openGLFeatureFactory.OPENGL_AUTO_SELECT)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo version (openGLFeatureFactory.OPENGL_MINIMUM:getName)) 0)
    (do
      (self:setVersionSelector openGLFeatureFactory.OPENGL_MINIMUM))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "OpenGLConfiguration: Error reading version selector: " ((. (require "allbinary_java") "to_string") version))) 0)))
  (var type (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo type (openGLFeatureFactory.OPENGL_AS_GAME_THREAD:getName)) 0)
    (do
      (self:setType openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo type (openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName)) 0)
    (do
      (self:setType openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))
    (do
      (error ((. (require "java.lang.Exception") "new") "OpenGLConfiguration: Error reading image color") 0)))
  (var imageColor (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo imageColor (openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setImageColor openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "OpenGLConfiguration: Error reading image color: " ((. (require "allbinary_java") "to_string") imageColor))) 0)))
  (var color (dataInputStream:readUTF))
  (if (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_565:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) (rawequal (self.tsUtil_pOpenGLConfiguration:compareTo color (openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888:getName)) 0)
    (do
      (self:setColor openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "OpenGLConfiguration: Error reading color: " ((. (require "allbinary_java") "to_string") color))) 0)))
  (PreLogUtil.put (.. "Read Configuration: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self "read")
  (values))
(fn OpenGLConfiguration.write [self]
  (var closeable NullCloseable.NULL_CLOSEABLE)
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put (.. "Write Configuration: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pOpenGLConfiguration))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a28_0 jf_a28_1 jf_a28_2) (values (pcall (fn [e]
      (error e 0)
      (values)) try_error))] (set try_ok jf_a28_0) (set try_error jf_a28_1) (set try_value jf_a28_2))))))
  (do
    (: (StreamUtil.getInstance) "close" closeable))
  (if (not try_ok)
    (do
      (error try_error 0))))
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
                  (self.logUtil:putF "Turning on OpenGL as Default" self self.commonStrings_pOpenGLConfiguration.INIT)
                  (features:addDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
                  (self.logUtil:putF (.. "Using OpenGL Type Feature: " ((. (require "allbinary_java") "to_string") (self:getType))) self self.commonStrings_pOpenGLConfiguration.INIT)
                  (features:addDefault (self:getType))
                  (self.logUtil:putF (.. "Using OpenGL ImageColor Feature: " ((. (require "allbinary_java") "to_string") (self:getImageColor))) self self.commonStrings_pOpenGLConfiguration.INIT)
                  (features:addDefault (self:getImageColor))
                  (self.logUtil:putF (.. "Using OpenGL Color Feature: " ((. (require "allbinary_java") "to_string") (self:getColor))) self self.commonStrings_pOpenGLConfiguration.INIT)
                  (features:addDefault (self:getColor))
                  (self.logUtil:putF (.. "Using OpenGL Version Selector Feature: " ((. (require "allbinary_java") "to_string") (self:getVersionSelector))) self self.commonStrings_pOpenGLConfiguration.INIT)
                  (features:addDefault (self:getVersionSelector)))))
            (do
              (self.logUtil:putF "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" self self.commonStrings_pOpenGLConfiguration.INIT))))
        (do
          (self.logUtil:putF "OpenGL is Off" self self.commonStrings_pOpenGLConfiguration.INIT))))
    (do
      (if (and (self:isOpenGL) (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
        (do
          (PreLogUtil.put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" self self.commonStrings_pOpenGLConfiguration.INIT)))))
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") self) self self.commonStrings_pOpenGLConfiguration.INIT)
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
  (set self.opengl_pOpenGLConfiguration opengl))
(fn OpenGLConfiguration.isOpenGL [self]
  self.opengl_pOpenGLConfiguration)
(fn OpenGLConfiguration.setImageColor [self imageColor]
  (set self.imageColor_pOpenGLConfiguration imageColor))
(fn OpenGLConfiguration.getImageColor [self]
  self.imageColor_pOpenGLConfiguration)
(fn OpenGLConfiguration.setColor [self color]
  (set self.color_pOpenGLConfiguration color))
(fn OpenGLConfiguration.getColor [self]
  self.color_pOpenGLConfiguration)
(fn OpenGLConfiguration.setVersionSelector [self versionSelector]
  (set self.versionSelector_pOpenGLConfiguration versionSelector))
(fn OpenGLConfiguration.getVersionSelector [self]
  self.versionSelector_pOpenGLConfiguration)
(fn OpenGLConfiguration.setType [self type]
  (set self.type_pOpenGLConfiguration type))
(fn OpenGLConfiguration.getType [self]
  self.type_pOpenGLConfiguration)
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
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set OpenGLConfiguration.__tostring (fn [self]
      (self:toString))))
(set OpenGLConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
OpenGLConfiguration

