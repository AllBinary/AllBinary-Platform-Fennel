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
(set MediaData.__index MediaData)
(set MediaData.className "MediaData")
(set MediaData.javaClassName "org.allbinary.logic.visual.media.MediaData")
(fn MediaData._init_fields [self]
  (if (= self.name_f_pMediaData nil)
    (do
      (set self.name_f_pMediaData nil)))
  (if (= self.type_pMediaData nil)
    (do
      (set self.type_pMediaData nil)))
  (if (= self.extension_pMediaData nil)
    (do
      (set self.extension_pMediaData nil))))
(fn MediaData._jinit [self a_Name]
  (MediaData._init_fields self)
  (set self.name_f_pMediaData a_Name)
  (set self.extension_pMediaData (.. "." ((. (require "allbinary_java") "to_string") self.name_f_pMediaData)))
  (set self.type_pMediaData (. (MediaTypeData.getInstance) "NOT_RESIZABLE_MEDIA"))
  (MediaData.hashMap:put a_Name self)
  self)
(fn MediaData.new [...]
  (var self (setmetatable {} MediaData))
  (MediaData._jinit self ...)
  self)
(fn MediaData.getName [self]
  self.name_f_pMediaData)
(fn MediaData.getType [self]
  self.type_pMediaData)
(fn MediaData.getExtension [self]
  self.extension_pMediaData)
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

