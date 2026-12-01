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
;; package org.allbinary.logic.communication.http
(var HttpData {})
(tset package.loaded "org.allbinary.logic.communication.http.HttpData" HttpData)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set HttpData.__index HttpData)
(set HttpData.className "HttpData")
(set HttpData.javaClassName "org.allbinary.logic.communication.http.HttpData")
(fn HttpData._init_fields [self]
  (if (= self.EQUALS nil)
    (do
      (set self.EQUALS nil)))
  (if (= self.PARAM_SEP nil)
    (do
      (set self.PARAM_SEP nil)))
  (if (= self.URL_PARAM_SEP nil)
    (do
      (set self.URL_PARAM_SEP nil)))
  (set self.URL_LABEL "Url: "))
(fn HttpData.getInstance []
  HttpData.instance_f)
(fn HttpData._jinit [self]
  (HttpData._init_fields self)
  (var commonSeps (CommonSeps.getInstance))
  (set self.EQUALS commonSeps.EQUALS)
  (set self.PARAM_SEP commonSeps.AMPERSAND)
  (set self.URL_PARAM_SEP commonSeps.QUESTION)
  self)
(fn HttpData.new [...]
  (var self (setmetatable {} HttpData))
  (HttpData._jinit self ...)
  self)
(set HttpData.instance_f (HttpData.new))
HttpData

