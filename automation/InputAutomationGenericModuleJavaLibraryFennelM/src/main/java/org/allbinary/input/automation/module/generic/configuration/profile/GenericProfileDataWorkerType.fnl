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
;; package org.allbinary.input.automation.module.generic.configuration.profile
(var GenericProfileDataWorkerType {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType" GenericProfileDataWorkerType)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var GenericProfileDataWorkerTypeInterface (require "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface"))
(var GenericProfileDataWorkerData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData"))
(var SavedCaptureGenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType"))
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
(set GenericProfileDataWorkerType.__index GenericProfileDataWorkerType)
(set GenericProfileDataWorkerType.className "GenericProfileDataWorkerType")
(set GenericProfileDataWorkerType.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType")
(set GenericProfileDataWorkerType.java_implements " GenericProfileDataWorkerTypeInterface ")
(do
  (set GenericProfileDataWorkerType.java_interfaces (fn []
      [GenericProfileDataWorkerTypeInterface])))
(fn GenericProfileDataWorkerType._init_fields [self]
  (if (= self.name_f_pGenericProfileDataWorkerType nil)
    (do
      (set self.name_f_pGenericProfileDataWorkerType nil))))
(fn GenericProfileDataWorkerType._jinit [self name]
  (GenericProfileDataWorkerType._init_fields self)
  (self:setName name)
  (GenericProfileDataWorkerType.hashMap:put (self:getName) self)
  self)
(fn GenericProfileDataWorkerType.new [...]
  (var self (setmetatable {} GenericProfileDataWorkerType))
  (GenericProfileDataWorkerType._jinit self ...)
  self)
(fn GenericProfileDataWorkerType.getName [self]
  self.name_f_pGenericProfileDataWorkerType)
(fn GenericProfileDataWorkerType.setName [self name]
  (set self.name_f_pGenericProfileDataWorkerType name))
(fn GenericProfileDataWorkerType.toXmlNode [self document]
  (var node (ModDomHelper.createTextNode document GenericProfileDataWorkerData.NAME self.name_f_pGenericProfileDataWorkerType))
  node)
(fn GenericProfileDataWorkerType.toString [self]
  (.. "GenericProfileDataWorkerType: " ((. (require "allbinary_java") "to_string") (self:getName))))
(do
  (set GenericProfileDataWorkerType.__tostring (fn [self]
      (self:toString))))
(fn GenericProfileDataWorkerType.getInstance [node]
  (var name (DomNodeHelper.getTextNodeValue node))
  (GenericProfileDataWorkerType.hashMap:get name))
(set GenericProfileDataWorkerType.hashMap (: (StdUtil.getInstance) "createHashMap"))
(set GenericProfileDataWorkerType.SAVED_CAPTURE SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE)
(set GenericProfileDataWorkerType.SCREEN_CAPTURE (GenericProfileDataWorkerType.new (.. "Screen " ((. (require "allbinary_java") "to_string") (InputImageType.CAPTURE:getName)))))
(set GenericProfileDataWorkerType.COMPARISON (GenericProfileDataWorkerType.new (InputImageType.COMPARISON:getName)))
(set GenericProfileDataWorkerType.MOTION (GenericProfileDataWorkerType.new (InputImageType.MOTION:getName)))
GenericProfileDataWorkerType

