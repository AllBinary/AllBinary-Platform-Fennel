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
;; package views
(var ValidationOnlyTempUtil {})
(tset package.loaded "views.ValidationOnlyTempUtil" ValidationOnlyTempUtil)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set ValidationOnlyTempUtil.__index ValidationOnlyTempUtil)
(set ValidationOnlyTempUtil.className "ValidationOnlyTempUtil")
(set ValidationOnlyTempUtil.javaClassName "views.ValidationOnlyTempUtil")
(fn ValidationOnlyTempUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ValidationOnlyTempUtil.getInstance []
  ValidationOnlyTempUtil.instance_f)
(fn ValidationOnlyTempUtil._jinit [self]
  (ValidationOnlyTempUtil._init_fields self)
  self)
(fn ValidationOnlyTempUtil.new [...]
  (var self (setmetatable {} ValidationOnlyTempUtil))
  (ValidationOnlyTempUtil._jinit self ...)
  self)
(fn ValidationOnlyTempUtil.view [self validationComponentInterface]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (: (validationComponentInterface:getTransformInfoInterface) "getName"))) self "view()")))
      (do
        (values "__jreturn" (. (StringUtil.getInstance) "EMPTY_STRING"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set ValidationOnlyTempUtil.instance_f (ValidationOnlyTempUtil.new))
ValidationOnlyTempUtil

