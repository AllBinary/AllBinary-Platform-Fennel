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
;; package org.allbinary.logic.system.hardware.android
(var AndroidHardware {})
(tset package.loaded "org.allbinary.logic.system.hardware.android.AndroidHardware" AndroidHardware)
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
(var Closeable (java_lazy "java.io.Closeable"))
(var FileReader (java_lazy "java.io.FileReader"))
(var LineNumberReader (java_lazy "java.io.LineNumberReader"))
(var NullCloseable (java_lazy "org.allbinary.logic.io.NullCloseable"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var HardwareInterface (java_lazy "org.allbinary.logic.system.hardware.HardwareInterface"))
(var UnknownHardware (java_lazy "org.allbinary.logic.system.hardware.components.android.UnknownHardware"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set AndroidHardware.__index AndroidHardware)
(set AndroidHardware.className "AndroidHardware")
(set AndroidHardware.javaClassName "org.allbinary.logic.system.hardware.android.AndroidHardware")
(set AndroidHardware.java_implements " HardwareInterface ")
(do
  (set AndroidHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn AndroidHardware._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pAndroidHardware (CommonStrings.getInstance))
  (set self.componentInterfaceVector_pAndroidHardware (BasicArrayListD.new))
  (set self.PROC_BUS_INPUT_DIRECTORY_pAndroidHardware "/proc/bus/input/")
  (set self.DEVICES_pAndroidHardware (.. ((. (require "allbinary_java") "to_string") self.PROC_BUS_INPUT_DIRECTORY_pAndroidHardware) "devices/"))
  (set self.MINHARDWARE_pAndroidHardware 3))
(fn AndroidHardware._jinit [self]
  (AndroidHardware._init_fields self)
  (self:init self.DEVICES_pAndroidHardware)
  (var size (self.componentInterfaceVector_pAndroidHardware:size))
  (if (< size self.MINHARDWARE_pAndroidHardware)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Enough Data For A Valid License On Linux") 0)))
  self)
(fn AndroidHardware.new [...]
  (var self (setmetatable {} AndroidHardware))
  (AndroidHardware._jinit self ...)
  self)
(fn AndroidHardware.init [self filePath]
  (var lineNumberReader NullCloseable.NULL_CLOSEABLE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set lineNumberReader (self:get filePath)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a27_0 jf_a27_1 jf_a27_2) (values (pcall (fn [e]
      (self.logUtil:put (.. "Hardware Data: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") self))) self self.commonStrings_pAndroidHardware.INIT e)
      (error e 0)
      (values)) try_error))] (set try_ok jf_a27_0) (set try_error jf_a27_1) (set try_value jf_a27_2))))))
  (do
    (if (not (rawequal lineNumberReader nil))
      (do
        (lineNumberReader:close))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AndroidHardware.get [self filePath]
  (set self.componentInterfaceVector_pAndroidHardware (BasicArrayListD.new))
  (var pciFile (FileReader.new filePath))
  (var lineNumberReader (LineNumberReader.new pciFile))
  (self.logUtil:putF "File Found" self self.commonStrings_pAndroidHardware.CONSTRUCTOR)
  (var nextLine (lineNumberReader:readLine))
  (while (not (rawequal nextLine nil))
    (set nextLine (lineNumberReader:readLine))
    (if (not (rawequal nextLine nil))
      (do
        (self.componentInterfaceVector_pAndroidHardware:add (UnknownHardware.new nextLine)))))
  lineNumberReader)
(fn AndroidHardware.getComponent [self index]
  (self.componentInterfaceVector_pAndroidHardware:get index))
(fn AndroidHardware.toString [self]
  (var stringBuilder (StringMaker.new))
  (var size (self.componentInterfaceVector_pAndroidHardware:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector_pAndroidHardware:get index))
    (stringBuilder:append ((. (require "allbinary_java") "to_string") componentInterface))
    (stringBuilder:append (. (CommonSeps.getInstance) "NEW_LINE")))
  ((. (require "allbinary_java") "to_string") stringBuilder))
(do
  (set AndroidHardware.__tostring (fn [self]
      (self:toString))))
(fn AndroidHardware.compareTo [self hardwareInterface]
  true)
(fn AndroidHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
AndroidHardware

