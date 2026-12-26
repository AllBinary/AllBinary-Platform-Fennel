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
(set NameSpaceRequestParam.__index NameSpaceRequestParam)
(set NameSpaceRequestParam.className "NameSpaceRequestParam")
(set NameSpaceRequestParam.javaClassName "org.allbinary.logic.communication.http.request.NameSpaceRequestParam")
(fn NameSpaceRequestParam._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.nameSpaceVector_pNameSpaceRequestParam nil)
    (do
      (set self.nameSpaceVector_pNameSpaceRequestParam nil)))
  (if (= self.nameSpacePropertiesHashMap_pNameSpaceRequestParam nil)
    (do
      (set self.nameSpacePropertiesHashMap_pNameSpaceRequestParam nil)))
  (if (= self.value_pNameSpaceRequestParam nil)
    (do
      (set self.value_pNameSpaceRequestParam nil))))
(fn NameSpaceRequestParam._jinit [self nameSpace value]
  (NameSpaceRequestParam._init_fields self)
  (set self.nameSpaceVector_pNameSpaceRequestParam (BasicArrayListD.new))
  (set self.nameSpacePropertiesHashMap_pNameSpaceRequestParam (: (StdUtil.getInstance) "createHashMap"))
  (set self.value_pNameSpaceRequestParam value)
  (var beginIndex (- (or (string.find nameSpace NameSpaceRequestParamData.NAME 1 true) 0) 1))
  (if (< beginIndex 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not a NameSpaceRequest") 0)))
  (var packages (string.sub nameSpace (+ (- (band (+ (+ (+ beginIndex (length NameSpaceRequestParamData.NAME)) (length NameSpaceRequestParamData.SEP)) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
  (var sepTokenizer (Tokenizer.new NameSpaceRequestParamData.SEP))
  (var nameSpaceWithPropertiesVector (sepTokenizer:getTokensFromString packages (BasicArrayListD.new)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "\nSep Tokens: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") nameSpaceWithPropertiesVector))) self "NameSpaceRequestParam()")))
  (var nameSpaceAndPropertiesTokenizer (Tokenizer.new NameSpaceRequestParamData.PROPERTIES))
  (var packageIndex 0)
  (var list_jf (BasicArrayListD.new))
  (var index 0)
  (var size (nameSpaceWithPropertiesVector:size))
  (while (< index size)
    (var nameSpaceWithProperties (nameSpaceWithPropertiesVector:get ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (list_jf:clear)
    (var nameSpaceAndPropertiesVector (nameSpaceAndPropertiesTokenizer:getTokensFromString nameSpaceWithProperties list_jf))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
      (do
        (self.logUtil:putF (.. "\nPackageName and PackageName Properties Tokens: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") nameSpaceAndPropertiesVector))) self "NameSpaceRequestParam()")))
    (if (> (nameSpaceAndPropertiesVector:size) 0)
      (do
        (var packageName (nameSpaceAndPropertiesVector:get 0))
        (if (rawequal packageName nil)
          (do
            (error ((. (require "java.lang.Exception") "new") "Package Name Is Null") 0)))
        (self.nameSpaceVector_pNameSpaceRequestParam:add packageName)
        (if (> (nameSpaceAndPropertiesVector:size) 1)
          (do
            (var properties (nameSpaceAndPropertiesVector:get 1))
            (var packagePropertiesHashMap (self:generatePackagePropertiesHashMap properties))
            (self.nameSpacePropertiesHashMap_pNameSpaceRequestParam:put ((. (require "java.lang.Integer") "toString") packageIndex) packagePropertiesHashMap)))
        (set packageIndex (- (band (+ (+ packageIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "NameSpace: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.nameSpaceVector_pNameSpaceRequestParam))) self "NameSpaceRequestParam()")))
  self)
(fn NameSpaceRequestParam.new [...]
  (var self (setmetatable {} NameSpaceRequestParam))
  (NameSpaceRequestParam._jinit self ...)
  self)
(fn NameSpaceRequestParam.getPackages [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "NameSpace: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self.nameSpaceVector_pNameSpaceRequestParam))) self "getPackages()")))
  self.nameSpaceVector_pNameSpaceRequestParam)
(fn NameSpaceRequestParam.getPackageProperties [self packageIndex]
  (var packagePropertiesHashMap (self.nameSpacePropertiesHashMap_pNameSpaceRequestParam:get ((. (require "java.lang.Integer") "toString") packageIndex)))
  (if (rawequal packagePropertiesHashMap nil)
    (do
      (set packagePropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "Package Properties: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") packagePropertiesHashMap))) self "getPackagesProperties()")))
  packagePropertiesHashMap)
(fn NameSpaceRequestParam.getValue [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "\nValue: " ((. (require "allbinary_java") "to_string") self.value_pNameSpaceRequestParam)) self "getValue()")))
  self.value_pNameSpaceRequestParam)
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
      (var java_v index2)
      (set index2 (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
      (if (> (propertyNameValueVector:size) 1)
        (do
          (var propertyValue (propertyNameValueVector:get ((fn []
      (var java_v index2)
      (set index2 (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
            (do
              (self.logUtil:putF (.. "\nProperty Name: " (.. ((. (require "allbinary_java") "to_string") propertyName) (.. "\nProperty Value: " ((. (require "allbinary_java") "to_string") propertyValue)))) self "generatePackagePropertiesHashMap()")))
          (packagePropertiesHashMap:put propertyName propertyValue))
        (do
          (packagePropertiesHashMap:put propertyName (. (StringUtil.getInstance) "EMPTY_STRING"))))))
  packagePropertiesHashMap)
NameSpaceRequestParam

