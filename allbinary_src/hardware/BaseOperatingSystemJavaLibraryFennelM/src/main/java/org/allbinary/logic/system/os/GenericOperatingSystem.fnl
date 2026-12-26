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
;; package org.allbinary.logic.system.os
(var GenericOperatingSystem {})
(tset package.loaded "org.allbinary.logic.system.os.GenericOperatingSystem" GenericOperatingSystem)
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
(var CharacterSet (java_lazy "org.allbinary.logic.java.character.CharacterSet"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var OperatingSystemInterface (require "org.allbinary.logic.system.os.OperatingSystemInterface"))
(var SystemProperties (java_lazy "org.allbinary.logic.system.os.SystemProperties"))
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
(set GenericOperatingSystem.__index GenericOperatingSystem)
(set GenericOperatingSystem.className "GenericOperatingSystem")
(set GenericOperatingSystem.javaClassName "org.allbinary.logic.system.os.GenericOperatingSystem")
(set GenericOperatingSystem.java_implements " OperatingSystemInterface ")
(do
  (set GenericOperatingSystem.java_interfaces (fn []
      [OperatingSystemInterface])))
(fn GenericOperatingSystem._init_fields [self]
  (if (= self.osName_pGenericOperatingSystem nil)
    (do
      (set self.osName_pGenericOperatingSystem nil)))
  (if (= self.osArch_pGenericOperatingSystem nil)
    (do
      (set self.osArch_pGenericOperatingSystem nil)))
  (if (= self.osVersion_pGenericOperatingSystem nil)
    (do
      (set self.osVersion_pGenericOperatingSystem nil)))
  (set self.characterSet_pGenericOperatingSystem (CharacterSet.new))
  (set self.scalable false))
(fn GenericOperatingSystem._jinit [self]
  (GenericOperatingSystem._init_fields self)
  (var systemProperties (SystemProperties.getInstance))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (stringValidationUtil:isEmpty (systemProperties:getName))
    (do
      (set self.osName_pGenericOperatingSystem EMPTY_STRING))
    (do
      (set self.osName_pGenericOperatingSystem (systemProperties:getName))))
  (if (stringValidationUtil:isEmpty (systemProperties:getArch))
    (do
      (set self.osArch_pGenericOperatingSystem EMPTY_STRING))
    (do
      (set self.osArch_pGenericOperatingSystem (systemProperties:getArch))))
  (if (stringValidationUtil:isEmpty (systemProperties:getVersion))
    (do
      (set self.osVersion_pGenericOperatingSystem EMPTY_STRING))
    (do
      (set self.osVersion_pGenericOperatingSystem (systemProperties:getVersion))))
  self)
(fn GenericOperatingSystem.new [...]
  (var self (setmetatable {} GenericOperatingSystem))
  (GenericOperatingSystem._jinit self ...)
  self)
(fn GenericOperatingSystem.getName [self]
  self.osName_pGenericOperatingSystem)
(fn GenericOperatingSystem.getVersion [self]
  self.osVersion_pGenericOperatingSystem)
(fn GenericOperatingSystem.getArch [self]
  self.osArch_pGenericOperatingSystem)
(fn GenericOperatingSystem.getCharacterSet [self]
  self.characterSet_pGenericOperatingSystem)
(fn GenericOperatingSystem.isOverScan [self]
  false)
(fn GenericOperatingSystem.getOverScanXPercent [self]
  100)
(fn GenericOperatingSystem.getOverScanYPercent [self]
  100)
(fn GenericOperatingSystem.isScalable [self]
  self.scalable)
(fn GenericOperatingSystem.isAutoHide [self]
  false)
(fn GenericOperatingSystem.toString [self]
  (var NEW_LINE (. (CommonSeps.getInstance) "NEW_LINE"))
  (var osBuffer (StringMaker.new))
  (osBuffer:append "Operating System Info: \n")
  (osBuffer:append (self:getName))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (self:getArch))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (self:getVersion))
  (osBuffer:append NEW_LINE)
  (osBuffer:append (: (StringUtil.getInstance) "toString" (self:getCharacterSet)))
  (osBuffer:append NEW_LINE)
  ((. (require "allbinary_java") "to_string") osBuffer))
(do
  (set GenericOperatingSystem.__tostring (fn [self]
      (self:toString))))
GenericOperatingSystem

