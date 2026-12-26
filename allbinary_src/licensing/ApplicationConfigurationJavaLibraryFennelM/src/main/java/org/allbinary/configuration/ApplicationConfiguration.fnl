;; Generated Code Do Not Modify
;; package org.allbinary.configuration
(var ApplicationConfiguration {})
(tset package.loaded "org.allbinary.configuration.ApplicationConfiguration" ApplicationConfiguration)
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
(set ApplicationConfiguration.__index ApplicationConfiguration)
(set ApplicationConfiguration.className "ApplicationConfiguration")
(set ApplicationConfiguration.javaClassName "org.allbinary.configuration.ApplicationConfiguration")
(fn ApplicationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.fullscreen_pApplicationConfiguration true)
  (set self.showTitleBar_pApplicationConfiguration false)
  (set self.progressBarView_pApplicationConfiguration false)
  (set self.FILE_pApplicationConfiguration "ReloadConfiguration.dat"))
(fn ApplicationConfiguration.getInstance []
  (if (rawequal ApplicationConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ApplicationConfiguration.instance_f (ApplicationConfiguration.new))))
  ApplicationConfiguration.instance_f)
(fn ApplicationConfiguration._jinit [self]
  (ApplicationConfiguration._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (FileFactory.getInstance) "isFile" self.FILE_pApplicationConfiguration)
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
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn ApplicationConfiguration.new [...]
  (var self (setmetatable {} ApplicationConfiguration))
  (ApplicationConfiguration._jinit self ...)
  self)
(fn ApplicationConfiguration.read [self]
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pApplicationConfiguration))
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
  (self.logUtil:putF (.. "Read Configuration: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self "read")
  (values))
(fn ApplicationConfiguration.write [self]
  (var closeable NullCloseable.NULL_CLOSEABLE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. "Write Configuration: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pApplicationConfiguration))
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
  (set self.fullscreen_pApplicationConfiguration fullscreen))
(fn ApplicationConfiguration.isFullscreen [self]
  self.fullscreen_pApplicationConfiguration)
(fn ApplicationConfiguration.setShowTitleBar [self showTitleBar]
  (set self.showTitleBar_pApplicationConfiguration showTitleBar))
(fn ApplicationConfiguration.isShowTitleBar [self]
  self.showTitleBar_pApplicationConfiguration)
(fn ApplicationConfiguration.setProgressBarView [self progressBarView]
  (set self.progressBarView_pApplicationConfiguration progressBarView))
(fn ApplicationConfiguration.isProgressBarView [self]
  self.progressBarView_pApplicationConfiguration)
(fn ApplicationConfiguration.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "isFullscreen: ")
  (stringBuffer:appendboolean (self:isFullscreen))
  (stringBuffer:append " isProgressBarView: ")
  (stringBuffer:appendboolean (self:isProgressBarView))
  (stringBuffer:append " isShowTitleBar: ")
  (stringBuffer:appendboolean (self:isShowTitleBar))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set ApplicationConfiguration.__tostring (fn [self]
      (self:toString))))
(set ApplicationConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
ApplicationConfiguration

