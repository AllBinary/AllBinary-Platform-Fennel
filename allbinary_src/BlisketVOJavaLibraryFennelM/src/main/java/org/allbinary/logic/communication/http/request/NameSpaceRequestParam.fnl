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
;; package org.allbinary.logic.communication.http.request
(var NameSpaceRequestParam {})
(tset package.loaded "org.allbinary.logic.communication.http.request.NameSpaceRequestParam" NameSpaceRequestParam)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var HtmlNameMathData (java_lazy "org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var NameSpaceRequestParamData (java_lazy "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData"))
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
(set NameSpaceRequestParam.__index NameSpaceRequestParam)
(set NameSpaceRequestParam.className "NameSpaceRequestParam")
(set NameSpaceRequestParam.javaClassName "org.allbinary.logic.communication.http.request.NameSpaceRequestParam")
(fn NameSpaceRequestParam._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.nameSpaceVector nil)
    (do
      (set self.nameSpaceVector nil)))
  (if (= self.nameSpacePropertiesHashMap nil)
    (do
      (set self.nameSpacePropertiesHashMap nil)))
  (if (= self.value nil)
    (do
      (set self.value nil))))
(fn NameSpaceRequestParam._jinit [self nameSpace value]
  (NameSpaceRequestParam._init_fields self)
  (set self.nameSpaceVector (BasicArrayListD.new))
  (set self.nameSpacePropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
  (set self.value value)
  (var beginIndex (- (or (string.find nameSpace NameSpaceRequestParamData.NAME 1 true) 0) 1))
  (if (< beginIndex 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not a NameSpaceRequest") 0)))
  (var packages (string.sub nameSpace (+ (+ (+ beginIndex (: NameSpaceRequestParamData.NAME "length")) (: NameSpaceRequestParamData.SEP "length")) 1)))
  (var sepTokenizer (Tokenizer.new NameSpaceRequestParamData.SEP))
  (var nameSpaceWithPropertiesVector (sepTokenizer:getTokensFromString packages (BasicArrayListD.new)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "\nSep Tokens: ") ((. (require "allbinary_java") "to_string") (tostring nameSpaceWithPropertiesVector))) self "NameSpaceRequestParam()")))
  (var nameSpaceAndPropertiesTokenizer (Tokenizer.new NameSpaceRequestParamData.PROPERTIES))
  (var packageIndex 0)
  (var list_jf (BasicArrayListD.new))
  (var index 0)
  (var size (nameSpaceWithPropertiesVector:size))
  (while (< index size)
    (var nameSpaceWithProperties (nameSpaceWithPropertiesVector:get ((fn []
      (var value index)
      (set index (+ value 1))
      value))))
    (list_jf:clear)
    (var nameSpaceAndPropertiesVector (nameSpaceAndPropertiesTokenizer:getTokensFromString nameSpaceWithProperties list_jf))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
      (do
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "\nPackageName and PackageName Properties Tokens: ") ((. (require "allbinary_java") "to_string") (tostring nameSpaceAndPropertiesVector))) self "NameSpaceRequestParam()")))
    (if (> (nameSpaceAndPropertiesVector:size) 0)
      (do
        (var packageName (nameSpaceAndPropertiesVector:get 0))
        (if (rawequal packageName nil)
          (do
            (error ((. (require "java.lang.Exception") "new") "Package Name Is Null") 0)))
        (self.nameSpaceVector:add packageName)
        (if (> (nameSpaceAndPropertiesVector:size) 1)
          (do
            (var properties (nameSpaceAndPropertiesVector:get 1))
            (var packagePropertiesHashMap (self:generatePackagePropertiesHashMap properties))
            (self.nameSpacePropertiesHashMap:put (tostring packageIndex) packagePropertiesHashMap)))
        (set packageIndex (+ packageIndex 1)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "NameSpace: ") ((. (require "allbinary_java") "to_string") (tostring self.nameSpaceVector))) self "NameSpaceRequestParam()")))
  self)
(fn NameSpaceRequestParam.new [...]
  (var self (setmetatable {} NameSpaceRequestParam))
  (NameSpaceRequestParam._jinit self ...)
  self)
(fn NameSpaceRequestParam.getPackages [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "NameSpace: ") ((. (require "allbinary_java") "to_string") (tostring self.nameSpaceVector))) self "getPackages()")))
  self.nameSpaceVector)
(fn NameSpaceRequestParam.getPackageProperties [self packageIndex]
  (var packagePropertiesHashMap (self.nameSpacePropertiesHashMap:get (tostring packageIndex)))
  (if (rawequal packagePropertiesHashMap nil)
    (do
      (set packagePropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Package Properties: ") ((. (require "allbinary_java") "to_string") (tostring packagePropertiesHashMap))) self "getPackagesProperties()")))
  packagePropertiesHashMap)
(fn NameSpaceRequestParam.getValue [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "\nValue: ") ((. (require "allbinary_java") "to_string") self.value)) self "getValue()")))
  self.value)
(fn NameSpaceRequestParam.generatePackagePropertiesHashMap [self properties]
  (var propertiesTokenizer (Tokenizer.new NameSpaceRequestParamData.PROPERTIESSEPARATOR))
  (var packagePropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var propertyVector (propertiesTokenizer:getTokensFromString properties (BasicArrayListD.new)))
  (var list_jf (BasicArrayListD.new))
  (var propertyTokenizer (Tokenizer.new (. (HtmlNameMathData.getInstance) "EQUALS")))
  (var index 0)
  (var size (propertyVector:size))
  (while (< index size)
    (var property (propertyVector:get index))
    (list_jf:clear)
    (var propertyNameValueVector (propertyTokenizer:getTokensFromString property list_jf))
    (var index2 0)
    (while (< index2 (propertyNameValueVector:size))
      (var propertyName (propertyNameValueVector:get ((fn []
      (var value index2)
      (set index2 (+ value 1))
      value))))
      (if (> (propertyNameValueVector:size) 1)
        (do
          (var propertyValue (propertyNameValueVector:get ((fn []
      (var value index2)
      (set index2 (+ value 1))
      value))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "\nProperty Name: ") ((. (require "allbinary_java") "to_string") propertyName))) ((. (require "allbinary_java") "to_string") "\nProperty Value: "))) ((. (require "allbinary_java") "to_string") propertyValue)) self "generatePackagePropertiesHashMap()")))
          (packagePropertiesHashMap:put propertyName propertyValue))
        (do
          (packagePropertiesHashMap:put propertyName (. (StringUtil.getInstance) "EMPTY_STRING"))))))
  packagePropertiesHashMap)
NameSpaceRequestParam

