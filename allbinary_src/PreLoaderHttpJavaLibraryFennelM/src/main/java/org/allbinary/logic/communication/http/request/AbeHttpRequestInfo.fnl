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
(set AbeHttpRequestInfo.__index AbeHttpRequestInfo)
(set AbeHttpRequestInfo.className "AbeHttpRequestInfo")
(set AbeHttpRequestInfo.javaClassName "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo")
(fn AbeHttpRequestInfo._init_fields [self]
  (set self.NAME_pAbeHttpRequestInfo "AbeHttpRequestInfo")
  (set self.abeHttpRequestInfoData_pAbeHttpRequestInfo (AbeHttpRequestInfoData.getInstance))
  (set self.commonSeps_pAbeHttpRequestInfo (CommonSeps.getInstance))
  (if (= self.httpUserAgent_pAbeHttpRequestInfo nil)
    (do
      (set self.httpUserAgent_pAbeHttpRequestInfo nil)))
  (if (= self.remoteAddress_pAbeHttpRequestInfo nil)
    (do
      (set self.remoteAddress_pAbeHttpRequestInfo nil)))
  (if (= self.remoteHost_pAbeHttpRequestInfo nil)
    (do
      (set self.remoteHost_pAbeHttpRequestInfo nil)))
  (if (= self.remoteHostByAddr_pAbeHttpRequestInfo nil)
    (do
      (set self.remoteHostByAddr_pAbeHttpRequestInfo nil)))
  (if (= self.remotePort_pAbeHttpRequestInfo nil)
    (do
      (set self.remotePort_pAbeHttpRequestInfo nil)))
  (if (= self.requestedFilePath_pAbeHttpRequestInfo nil)
    (do
      (set self.requestedFilePath_pAbeHttpRequestInfo nil))))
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
  (set self.httpUserAgent_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT)))
  (set self.remoteAddress_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS)))
  (set self.remoteHost_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST)))
  (set self.remoteHostByAddr_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS)))
  (set self.remotePort_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT)))
  (set self.requestedFilePath_pAbeHttpRequestInfo (stringUtil:getNonNull (hashMap:get self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH)))
  self)
(fn AbeHttpRequestInfo._new1_2 [self httpServletRequest]
  (AbeHttpRequestInfo._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (set self.httpUserAgent_pAbeHttpRequestInfo stringUtil.EMPTY_STRING)
  (var enumuration (httpServletRequest:getHeaderNames))
  (while (enumuration:hasMoreElements)
    (var key (enumuration:nextElement))
    (var value (httpServletRequest:getHeader key))
    (if (>= (- (or (string.find key "user" 1 true) 0) 1) 0)
      (do
        (set self.httpUserAgent_pAbeHttpRequestInfo (.. "key: " (.. ((. (require "allbinary_java") "to_string") key) (.. " value: " ((. (require "allbinary_java") "to_string") value))))))))
  (set self.remoteHostByAddr_pAbeHttpRequestInfo stringUtil.EMPTY_STRING)
  (set self.remoteAddress_pAbeHttpRequestInfo (httpServletRequest:getRemoteAddr))
  (set self.remoteHost_pAbeHttpRequestInfo (httpServletRequest:getRemoteHost))
  (set self.requestedFilePath_pAbeHttpRequestInfo (httpServletRequest:getServletPath))
  (set self.remotePort_pAbeHttpRequestInfo ((. (require "java.lang.Integer") "toString") (httpServletRequest:getRemotePort)))
  self)
(fn AbeHttpRequestInfo.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT self.httpUserAgent_pAbeHttpRequestInfo)
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS self.remoteAddress_pAbeHttpRequestInfo)
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST self.remoteHost_pAbeHttpRequestInfo)
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS self.remoteHostByAddr_pAbeHttpRequestInfo)
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT self.remotePort_pAbeHttpRequestInfo)
  (hashMap:put self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH self.requestedFilePath_pAbeHttpRequestInfo)
  hashMap)
(fn AbeHttpRequestInfo.toVector [self]
  (var vector (BasicArrayListD.new))
  (vector:add self.httpUserAgent_pAbeHttpRequestInfo)
  (vector:add self.remoteAddress_pAbeHttpRequestInfo)
  (vector:add self.remoteHost_pAbeHttpRequestInfo)
  (vector:add self.remoteHostByAddr_pAbeHttpRequestInfo)
  (vector:add self.remotePort_pAbeHttpRequestInfo)
  (vector:add self.requestedFilePath_pAbeHttpRequestInfo)
  vector)
(fn AbeHttpRequestInfo.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" self.NAME_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.HTTP_USER_AGENT) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.httpUserAgent_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.SPACE) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_ADDRESS) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.remoteAddress_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.SPACE) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.remoteHost_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.SPACE) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_HOST_BY_ADDRESS) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.remoteHostByAddr_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.SPACE) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REMOTE_PORT) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.remotePort_pAbeHttpRequestInfo) "append" self.commonSeps_pAbeHttpRequestInfo.SPACE) "append" self.abeHttpRequestInfoData_pAbeHttpRequestInfo.REQUEST_FILE_PATH) "append" self.commonSeps_pAbeHttpRequestInfo.COLON_SEP) "append" self.requestedFilePath_pAbeHttpRequestInfo)))
(do
  (set AbeHttpRequestInfo.__tostring (fn [self]
      (self:toString))))
AbeHttpRequestInfo

