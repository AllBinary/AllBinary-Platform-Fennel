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
(var AbeHttpRequestInfo {})
(tset package.loaded "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo" AbeHttpRequestInfo)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var AbeHttpRequestInfoData (java_lazy "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set AbeHttpRequestInfo.__index AbeHttpRequestInfo)
(set AbeHttpRequestInfo.className "AbeHttpRequestInfo")
(set AbeHttpRequestInfo.javaClassName "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo")
(fn AbeHttpRequestInfo._init_fields [self]
  (set self.NAME "AbeHttpRequestInfo")
  (set self.abeHttpRequestInfoData (AbeHttpRequestInfoData.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (if (= self.httpUserAgent nil)
    (do
      (set self.httpUserAgent nil)))
  (if (= self.remoteAddress nil)
    (do
      (set self.remoteAddress nil)))
  (if (= self.remoteHost nil)
    (do
      (set self.remoteHost nil)))
  (if (= self.remoteHostByAddr nil)
    (do
      (set self.remoteHostByAddr nil)))
  (if (= self.remotePort nil)
    (do
      (set self.remotePort nil)))
  (if (= self.requestedFilePath nil)
    (do
      (set self.requestedFilePath nil))))
(fn AbeHttpRequestInfo._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (AbeHttpRequestInfo._new1 self ...))
    (do
      (error (.. "No constructor of AbeHttpRequestInfo takes " (.. count " arguments")))
      (values))))
(fn AbeHttpRequestInfo.new [...]
  (var self (setmetatable {} AbeHttpRequestInfo))
  (AbeHttpRequestInfo._jinit self ...)
  self)
(fn AbeHttpRequestInfo._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))
    (do
      (AbeHttpRequestInfo._new1_1 self ...))
    (do
      (AbeHttpRequestInfo._new1_2 self ...))))
(fn AbeHttpRequestInfo._new1_1 [self hashMap]
  (AbeHttpRequestInfo._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (set self.httpUserAgent (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.HTTP_USER_AGENT)))
  (set self.remoteAddress (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.REMOTE_ADDRESS)))
  (set self.remoteHost (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.REMOTE_HOST)))
  (set self.remoteHostByAddr (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS)))
  (set self.remotePort (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.REMOTE_PORT)))
  (set self.requestedFilePath (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData.REQUEST_FILE_PATH)))
  self)
(fn AbeHttpRequestInfo._new1_2 [self httpServletRequest]
  (AbeHttpRequestInfo._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (set self.httpUserAgent stringUtil.EMPTY_STRING)
  (var enumuration (httpServletRequest:getHeaderNames))
  (while (enumuration:hasMoreElements)
    (var key (enumuration:nextElement))
    (var value (httpServletRequest:getHeader key))
    (if (>= (- (or (string.find key "user" 1 true) 0) 1) 0)
      (do
        (set self.httpUserAgent (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "key: ") ((. (require "allbinary_java") "to_string") key))) ((. (require "allbinary_java") "to_string") " value: "))) ((. (require "allbinary_java") "to_string") value))))))
  (set self.remoteHostByAddr stringUtil.EMPTY_STRING)
  (set self.remoteAddress (httpServletRequest:getRemoteAddr))
  (set self.remoteHost (httpServletRequest:getRemoteHost))
  (set self.requestedFilePath (httpServletRequest:getServletPath))
  (set self.remotePort (tostring (httpServletRequest:getRemotePort)))
  self)
(fn AbeHttpRequestInfo.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put self.abeHttpRequestInfoData.HTTP_USER_AGENT self.httpUserAgent)
  (hashMap:put self.abeHttpRequestInfoData.REMOTE_ADDRESS self.remoteAddress)
  (hashMap:put self.abeHttpRequestInfoData.REMOTE_HOST self.remoteHost)
  (hashMap:put self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS self.remoteHostByAddr)
  (hashMap:put self.abeHttpRequestInfoData.REMOTE_PORT self.remotePort)
  (hashMap:put self.abeHttpRequestInfoData.REQUEST_FILE_PATH self.requestedFilePath)
  hashMap)
(fn AbeHttpRequestInfo.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add self.httpUserAgent)
  (vector:add self.remoteAddress)
  (vector:add self.remoteHost)
  (vector:add self.remoteHostByAddr)
  (vector:add self.remotePort)
  (vector:add self.requestedFilePath)
  vector)
(fn AbeHttpRequestInfo.toString [self]
  (tostring (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" self.NAME) "append" self.commonSeps.COLON_SEP) "append" self.abeHttpRequestInfoData.HTTP_USER_AGENT) "append" self.commonSeps.COLON_SEP) "append" self.httpUserAgent) "append" self.commonSeps.SPACE) "append" self.abeHttpRequestInfoData.REMOTE_ADDRESS) "append" self.commonSeps.COLON_SEP) "append" self.remoteAddress) "append" self.commonSeps.SPACE) "append" self.abeHttpRequestInfoData.REMOTE_HOST) "append" self.commonSeps.COLON_SEP) "append" self.remoteHost) "append" self.commonSeps.SPACE) "append" self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS) "append" self.commonSeps.COLON_SEP) "append" self.remoteHostByAddr) "append" self.commonSeps.SPACE) "append" self.abeHttpRequestInfoData.REMOTE_PORT) "append" self.commonSeps.COLON_SEP) "append" self.remotePort) "append" self.commonSeps.SPACE) "append" self.abeHttpRequestInfoData.REQUEST_FILE_PATH) "append" self.commonSeps.COLON_SEP) "append" self.requestedFilePath)))
(do
  (set AbeHttpRequestInfo.__tostring (fn [self]
      (self:toString))))
AbeHttpRequestInfo

