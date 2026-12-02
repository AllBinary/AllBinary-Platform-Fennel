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
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
  (set self.progressBarView false))
(fn ApplicationConfiguration.getInstance []
  (if (rawequal ApplicationConfiguration.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ApplicationConfiguration.instance_f (ApplicationConfiguration.new))))
  ApplicationConfiguration.instance_f)
(fn ApplicationConfiguration._jinit [self]
  (ApplicationConfiguration._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:read)
      (values))))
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
  (self:setFullscreen true)
  (self:setProgressBarView false)
  (self:setShowTitleBar false)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Read Configuration: ") ((. (require "allbinary_java") "to_string") (tostring self))) self "read")
  (values))
(fn ApplicationConfiguration.write [self] nil)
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

