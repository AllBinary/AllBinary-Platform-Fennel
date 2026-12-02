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
;; package org.allbinary.logic.visual.media
(var MediaData {})
(tset package.loaded "org.allbinary.logic.visual.media.MediaData" MediaData)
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
(var MediaDataFactory (java_lazy "org.allbinary.logic.visual.media.MediaDataFactory"))
(var MediaTypeData (java_lazy "org.allbinary.logic.visual.media.MediaTypeData"))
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
(set MediaData.__index MediaData)
(set MediaData.className "MediaData")
(set MediaData.javaClassName "org.allbinary.logic.visual.media.MediaData")
(fn MediaData._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.extension nil)
    (do
      (set self.extension nil))))
(fn MediaData._jinit [self a_Name]
  (MediaData._init_fields self)
  (set self.name_f a_Name)
  (set self.extension (.. ((. (require "allbinary_java") "to_string") ".") ((. (require "allbinary_java") "to_string") self.name_f)))
  (set self.type (. (MediaTypeData.getInstance) "NOT_RESIZABLE_MEDIA"))
  (MediaData.hashMap:put a_Name self)
  self)
(fn MediaData.new [...]
  (var self (setmetatable {} MediaData))
  (MediaData._jinit self ...)
  self)
(fn MediaData.getName [self]
  self.name_f)
(fn MediaData.getType [self]
  self.type)
(fn MediaData.getExtension [self]
  self.extension)
(fn MediaData.isConvertableTo [self mediaData]
  (if (and (rawequal self (. (MediaDataFactory.getInstance) "GIF")) (rawequal mediaData (. (MediaDataFactory.getInstance) "JPG")))
    (do
      true)
    (do
      false)))
(fn MediaData.toString [self]
  (self:getName))
(do
  (set MediaData.__tostring (fn [self]
      (self:toString))))
(fn MediaData.get [a_Name]
  (var mediaData (MediaData.hashMap:get a_Name))
  (if (not (rawequal mediaData nil))
    (do
      mediaData)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Such MediaData") 0)
      (values))))
(fn MediaData.getDefault []
  (. (MediaDataFactory.getInstance) "JPG"))
(fn MediaData.toHashMap []
  MediaData.hashMap)
(set MediaData.hashMap (: (StdUtil.getInstance) "createHashMap"))
MediaData

