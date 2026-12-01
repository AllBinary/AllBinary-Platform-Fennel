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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ResourceUtil {})
(tset package.loaded "org.allbinary.data.resource.ResourceUtil" ResourceUtil)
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
(set ResourceUtil.__index ResourceUtil)
(set ResourceUtil.className "ResourceUtil")
(set ResourceUtil.javaClassName "org.allbinary.data.resource.ResourceUtil")
(fn ResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.context (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.resources (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.hashMap (: (StdUtil.getInstance) "createHashtable")))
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
  self.context)
(fn ResourceUtil.setContextFromActivity [self activity]
  (set self.context activity))
(fn ResourceUtil.setContext [self aContext]
  (set self.context aContext))
(fn ResourceUtil.getResourceId [self resource]
  (var value (self.hashMap:get resource))
  (if (not (rawequal (DebugFactory.getInstance) (NoDebug.getInstance)))
    (do
      (PreLogUtil.put (tostring (: (: (: (StringMaker.new) "append" resource) "append" (. (CommonSeps.getInstance) "COLON")) "append" (tostring value))) self "getResourceId")))
  value)
(fn ResourceUtil.addResource [self resource value]
  (if (not (rawequal (DebugFactory.getInstance) (NoDebug.getInstance)))
    (do
      (PreLogUtil.put (tostring (: (: (: (StringMaker.new) "append" resource) "append" (. (CommonSeps.getInstance) "COLON")) "append" (tostring value))) self "addResource")
      (if (self:containsDuplicate resource value)
        (do
          (ForcedLogUtil.log (tostring (: (: (StringMaker.new) "append" "Found Duplicate Resource: ") "append" resource)) self)))))
  (self.hashMap:put resource value)
  (values))
(fn ResourceUtil.containsDuplicate [self resource value]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" self.hashMap))
  (do
    (var index (or objectArray.n (length objectArray)))
    (while (and (not jf_ret_18) (>= ((fn []
      (set index (- index 1))
      index)) 0))
      (var integer (self.hashMap:get (. objectArray (+ index 1))))
      (if (not (rawequal resource (. objectArray (+ index 1))))
        (do
          (if (not (rawequal value integer))
            (do
              (if (rawequal ((. (require "allbinary_java") "number_value") value "intValue") ((. (require "allbinary_java") "number_value") integer "intValue"))
                (do
                  (set jf_ret_18 true) (set jf_val_18 true)))))))))
  (if jf_ret_18 jf_val_18
    (do
    false)))
(fn ResourceUtil.setResources [self resources]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Resource Loader: ") "append" (or (. (getmetatable resources) "javaClassName") (. (getmetatable resources) "className")))) self "setResources")
  (set self.resources resources))
(fn ResourceUtil.getResourceAsStream [self resource]
  (var integer (self.hashMap:get resource))
  (var id ((. (require "allbinary_java") "number_value") integer "intValue"))
  (var resources self.resources)
  (var inputStream (resources:openRawResource id))
  (if (not (rawequal inputStream nil))
    (do
      inputStream)
    (do
      inputStream)))
(set ResourceUtil.instance_f (ResourceUtil.new))
ResourceUtil

