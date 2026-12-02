;; Generated Code Do Not Modify
;; package org.allbinary.configuration
(var ApplicationConfiguration {})
(tset package.loaded "org.allbinary.configuration.ApplicationConfiguration" ApplicationConfiguration)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var NullCloseable (java_lazy "org.allbinary.logic.io.NullCloseable"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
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
(set ApplicationConfiguration.__index ApplicationConfiguration)
(set ApplicationConfiguration.className "ApplicationConfiguration")
(set ApplicationConfiguration.javaClassName "org.allbinary.configuration.ApplicationConfiguration")
(fn ApplicationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.fullscreen true)
  (set self.showTitleBar false)
  (set self.progressBarView false)
  (set self.FILE "ReloadConfiguration.dat"))
(fn ApplicationConfiguration.getInstance []
  (if (rawequal ApplicationConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ApplicationConfiguration.instance_f (ApplicationConfiguration.new))))
  ApplicationConfiguration.instance_f)
(fn ApplicationConfiguration._jinit [self]
  (ApplicationConfiguration._init_fields self)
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
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  self)
(fn ApplicationConfiguration.new [...]
  (var self (setmetatable {} ApplicationConfiguration))
  (ApplicationConfiguration._jinit self ...)
  self)
(fn ApplicationConfiguration.read [self]
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
  (var dataInputStream (AbDataInputStream.new fileInputStream))
  (var fullScreen (dataInputStream:readInt))
  (if (rawequal fullScreen 0)
    (do
      (self:setFullscreen false)) (rawequal fullScreen 1)
    (do
      (self:setFullscreen true))
    (do
      (error ((. (require "java.lang.Exception") "new") "Invalid FullScreen ActivityConfiguration") 0)))
  (var progressBarView (dataInputStream:readInt))
  (if (rawequal progressBarView 0)
    (do
      (self:setProgressBarView false)) (rawequal progressBarView 1)
    (do
      (self:setProgressBarView true))
    (do
      (error ((. (require "java.lang.Exception") "new") "Invalid ProgressBarView ActivityConfiguration") 0)))
  (var showTitleBar (dataInputStream:readInt))
  (if (rawequal showTitleBar 0)
    (do
      (self:setShowTitleBar false)) (rawequal showTitleBar 1)
    (do
      (self:setShowTitleBar true))
    (do
      (error ((. (require "java.lang.Exception") "new") "Invalid ShowTitleBar ActivityConfiguration") 0)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Read Configuration: ") ((. (require "allbinary_java") "to_string") (tostring self))) self "read")
  (values))
(fn ApplicationConfiguration.write [self]
  (var closeable NullCloseable.NULL_CLOSEABLE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Write Configuration: ") ((. (require "allbinary_java") "to_string") (tostring self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
      (var dataOutputStream (AbDataOutputStream.new fileOutputStream))
      (set closeable dataOutputStream)
      (if (self:isFullscreen)
        (do
          (dataOutputStream:writeInt 1))
        (do
          (dataOutputStream:writeInt 0)))
      (if (self:isProgressBarView)
        (do
          (dataOutputStream:writeInt 1))
        (do
          (dataOutputStream:writeInt 0)))
      (if (self:isShowTitleBar)
        (do
          (dataOutputStream:writeInt 1))
        (do
          (dataOutputStream:writeInt 0)))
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
(fn ApplicationConfiguration.update [self gameFeature]
  (if (rawequal gameFeature (. (MainFeatureFactory.getInstance) "FULL_SCREEN"))
    (do
      (var features (Features.getInstance))
      (if (features:isFeature gameFeature)
        (do
          (if (not (pick-values 1 (self:isFullscreen)))
            (do
              (self:setFullscreen true)
              (self:write))))
        (do
          (if (self:isFullscreen)
            (do
              (self:setFullscreen false)
              (self:write))))))))
(fn ApplicationConfiguration.setFullscreen [self fullscreen]
  (set self.fullscreen fullscreen))
(fn ApplicationConfiguration.isFullscreen [self]
  self.fullscreen)
(fn ApplicationConfiguration.setShowTitleBar [self showTitleBar]
  (set self.showTitleBar showTitleBar))
(fn ApplicationConfiguration.isShowTitleBar [self]
  self.showTitleBar)
(fn ApplicationConfiguration.setProgressBarView [self progressBarView]
  (set self.progressBarView progressBarView))
(fn ApplicationConfiguration.isProgressBarView [self]
  self.progressBarView)
(fn ApplicationConfiguration.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "isFullscreen: ")
  (stringBuffer:appendboolean (self:isFullscreen))
  (stringBuffer:append " isProgressBarView: ")
  (stringBuffer:appendboolean (self:isProgressBarView))
  (stringBuffer:append " isShowTitleBar: ")
  (stringBuffer:appendboolean (self:isShowTitleBar))
  (tostring stringBuffer))
(do
  (set ApplicationConfiguration.__tostring (fn [self]
      (self:toString))))
(set ApplicationConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
ApplicationConfiguration

