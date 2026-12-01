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
(var AbeHttpRequestInfoData {})
(tset package.loaded "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData" AbeHttpRequestInfoData)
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
(set AbeHttpRequestInfoData.__index AbeHttpRequestInfoData)
(set AbeHttpRequestInfoData.className "AbeHttpRequestInfoData")
(set AbeHttpRequestInfoData.javaClassName "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData")
(fn AbeHttpRequestInfoData._init_fields [self]
  (set self.HTTP_USER_AGENT "HTTP_USER_AGENT")
  (set self.REMOTE_ADDRESS "REMOTE_ADDRESS")
  (set self.REMOTE_HOST "REMOTE_HOST")
  (set self.REMOTE_HOST_BY_ADDRESS "REMOTE_HOST_BY_ADDRESS")
  (set self.REMOTE_PORT "REMOTE_PORT")
  (set self.REQUEST_FILE_PATH "REQUEST_FILE_PATH"))
(fn AbeHttpRequestInfoData.getInstance []
  AbeHttpRequestInfoData.instance_f)
(fn AbeHttpRequestInfoData._jinit [self]
  (AbeHttpRequestInfoData._init_fields self)
  self)
(fn AbeHttpRequestInfoData.new [...]
  (var self (setmetatable {} AbeHttpRequestInfoData))
  (AbeHttpRequestInfoData._jinit self ...)
  self)
(set AbeHttpRequestInfoData.instance_f (AbeHttpRequestInfoData.new))
AbeHttpRequestInfoData

