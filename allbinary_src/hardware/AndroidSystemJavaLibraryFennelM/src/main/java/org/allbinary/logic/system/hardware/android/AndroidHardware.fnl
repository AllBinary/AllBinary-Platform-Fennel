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
(set AndroidHardware.__index AndroidHardware)
(set AndroidHardware.className "AndroidHardware")
(set AndroidHardware.javaClassName "org.allbinary.logic.system.hardware.android.AndroidHardware")
(set AndroidHardware.java_implements " HardwareInterface ")
(do
  (set AndroidHardware.java_interfaces (fn []
      [HardwareInterface])))
(fn AndroidHardware._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.componentInterfaceVector (BasicArrayListD.new))
  (set self.PROC_BUS_INPUT_DIRECTORY "/proc/bus/input/")
  (set self.DEVICES (.. ((. (require "allbinary_java") "to_string") self.PROC_BUS_INPUT_DIRECTORY) ((. (require "allbinary_java") "to_string") "devices/")))
  (set self.MINHARDWARE 3))
(fn AndroidHardware._jinit [self]
  (AndroidHardware._init_fields self)
  (self:init self.DEVICES)
  (var size (self.componentInterfaceVector:size))
  (if (< size self.MINHARDWARE)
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Hardware Data: ") ((. (require "allbinary_java") "to_string") (tostring self))) self self.commonStrings.INIT e)
      (error e 0)))
  (do
    (if (not (rawequal lineNumberReader nil))
      (do
        (lineNumberReader:close)))))
(fn AndroidHardware.get [self filePath]
  (set self.componentInterfaceVector (BasicArrayListD.new))
  (var pciFile (FileReader.new filePath))
  (var lineNumberReader (LineNumberReader.new pciFile))
  (self.logUtil:putF "File Found" self self.commonStrings.CONSTRUCTOR)
  (var nextLine (lineNumberReader:readLine))
  (while (not (rawequal nextLine nil))
    (set nextLine (lineNumberReader:readLine))
    (self.componentInterfaceVector:add (UnknownHardware.new nextLine)))
  lineNumberReader)
(fn AndroidHardware.getComponent [self index]
  (self.componentInterfaceVector:get index))
(fn AndroidHardware.toString [self]
  (var stringBuilder (StringMaker.new))
  (var size (self.componentInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var componentInterface (self.componentInterfaceVector:get index))
    (stringBuilder:append (tostring componentInterface))
    (stringBuilder:append (. (CommonSeps.getInstance) "NEW_LINE")))
  (tostring stringBuilder))
(do
  (set AndroidHardware.__tostring (fn [self]
      (self:toString))))
(fn AndroidHardware.compareTo [self hardwareInterface]
  true)
(fn AndroidHardware.difference [self hardwareInterface]
  (. (StdUtil.getInstance) "NULL_TABLE"))
AndroidHardware

