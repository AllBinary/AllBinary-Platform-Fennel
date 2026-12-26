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
;; package org.allbinary.data.resource
(var ResourceUtil {})
(tset package.loaded "org.allbinary.data.resource.ResourceUtil" ResourceUtil)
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
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var Activity (java_lazy "android.app.Activity"))
(var Context (java_lazy "android.content.Context"))
(var Resources (java_lazy "android.content.res.Resources"))
(var DebugFactory (java_lazy "org.allbinary.debug.DebugFactory"))
(var NoDebug (java_lazy "org.allbinary.debug.NoDebug"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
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
(set ResourceUtil.__index ResourceUtil)
(set ResourceUtil.className "ResourceUtil")
(set ResourceUtil.javaClassName "org.allbinary.data.resource.ResourceUtil")
(fn ResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.context_pResourceUtil (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.resources_pResourceUtil (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.hashMap_pResourceUtil (: (StdUtil.getInstance) "createHashtable")))
(fn ResourceUtil.getInstance []
  ResourceUtil.instance_f)
(fn ResourceUtil._jinit [self]
  (ResourceUtil._init_fields self)
  self)
(fn ResourceUtil.new [...]
  (var self (setmetatable {} ResourceUtil))
  (ResourceUtil._jinit self ...)
  self)
(fn ResourceUtil.setLoadingPaths [self path ext]
  (self.logUtil:putF (. (CommonStrings.getInstance) "NOT_IMPLEMENTED") self "setLoadingPaths")
  (values))
(fn ResourceUtil.getContext [self]
  self.context_pResourceUtil)
(fn ResourceUtil.setContextFromActivity [self activity]
  (set self.context_pResourceUtil activity))
(fn ResourceUtil.setContext [self aContext]
  (set self.context_pResourceUtil aContext))
(fn ResourceUtil.getResourceId [self resource]
  (var value (self.hashMap_pResourceUtil:get resource))
  (if (not (rawequal (DebugFactory.getInstance) (NoDebug.getInstance)))
    (do
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" resource) "append" (. (CommonSeps.getInstance) "COLON")) "append" ((. (require "allbinary_java") "to_string") value))) self "getResourceId")))
  value)
(fn ResourceUtil.addResource [self resource value]
  (if (not (rawequal (DebugFactory.getInstance) (NoDebug.getInstance)))
    (do
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" resource) "append" (. (CommonSeps.getInstance) "COLON")) "append" ((. (require "allbinary_java") "to_string") value))) self "addResource")
      (if (self:containsDuplicate resource value)
        (do
          (ForcedLogUtil.log ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Found Duplicate Resource: ") "append" resource)) self)))))
  (self.hashMap_pResourceUtil:put resource value)
  (values))
(fn ResourceUtil.containsDuplicate [self resource value]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" self.hashMap_pResourceUtil))
  (do
    (var index (or objectArray.n (length objectArray)))
    (while (and (not jf_ret_30) (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0))
      (var integer (self.hashMap_pResourceUtil:get (. objectArray (+ index 1))))
      (if (not (rawequal resource (. objectArray (+ index 1))))
        (do
          (if (not (rawequal value integer))
            (do
              (if (rawequal ((. (require "allbinary_java") "number_value") value "intValue") ((. (require "allbinary_java") "number_value") integer "intValue"))
                (do
                  (set jf_ret_30 true) (set jf_val_30 true)))))))))
  (if jf_ret_30 jf_val_30
    (do
    false)))
(fn ResourceUtil.setResources [self resources]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Resource Loader: ") "append" (or (. ((. (require "allbinary_java") "get_class") resources) "javaClassName") (. ((. (require "allbinary_java") "get_class") resources) "className")))) self "setResources")
  (set self.resources_pResourceUtil resources))
(fn ResourceUtil.getId [self resource]
  (if (self.hashMap_pResourceUtil:containsKey resource)
    (do
      ((. (require "allbinary_java") "number_value") (pick-values 1 (self.hashMap_pResourceUtil:get resource)) "intValue"))
    (do
      (var start (- (band (+ (+ (resource:lastIndexOf "/") 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var dot (- (or (string.find resource "." (+ start 1) true) 0) 1))
      (var name ((fn []
      (if (< dot 0)
        (do
          (string.sub resource (+ start 1)))
        (do
          (string.sub resource (+ start 1) dot))))))
      (var resources self.resources_pResourceUtil)
      (var packageName (: (self:getContext) "getPackageName"))
      (var typeArray ((fn []
      (if (< dot 0)
        (do
          ResourceUtil.RAW_FIRST)
        (do
          ResourceUtil.DRAWABLE_FIRST)))))
      (var id (resources:getIdentifier name (. typeArray 1) packageName))
      (if (rawequal id 0)
        (do
          (set id (resources:getIdentifier name (. typeArray 2) packageName))))
      (if (rawequal id 0)
        (do
          (error (java_exception "IOException" ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "No resource: ") "append" resource))) 0)))
      id)))
(fn ResourceUtil.getResourceAsStream [self resource]
  (var id (self:getId resource))
  (var resources self.resources_pResourceUtil)
  (var inputStream (resources:openRawResource id))
  (if (not (rawequal inputStream nil))
    (do
      inputStream)
    (do
      inputStream)))
(set ResourceUtil.RAW_FIRST ["raw" "drawable"])
(set ResourceUtil.DRAWABLE_FIRST ["drawable" "raw"])
(set ResourceUtil.instance_f (ResourceUtil.new))
ResourceUtil

