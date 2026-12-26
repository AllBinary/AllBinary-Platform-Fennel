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
;; package org.allbinary.logic.system.hardware.components.linux
(var Cpu {})
(tset package.loaded "org.allbinary.logic.system.hardware.components.linux.Cpu" Cpu)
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
(var FileReader (java_lazy "java.io.FileReader"))
(var LineNumberReader (java_lazy "java.io.LineNumberReader"))
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CpuInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.CpuInterface"))
(var HardwareComponentInterface (java_lazy "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CpuInfo (java_lazy "org.allbinary.logic.system.hardware.components.linux.CpuInfo"))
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
(set Cpu.__index Cpu)
(set Cpu.className "Cpu")
(set Cpu.javaClassName "org.allbinary.logic.system.hardware.components.linux.Cpu")
(set Cpu.java_implements " CpuInterface HardwareComponentInterface ")
(do
  (set Cpu.java_interfaces (fn []
      [CpuInterface HardwareComponentInterface])))
(fn Cpu._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.CPUFILE_pCpu "/proc/cpuinfo")
  (if (= self.cpuHashMap_pCpu nil)
    (do
      (set self.cpuHashMap_pCpu nil))))
(fn Cpu._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Cpu._new1 self ...)) (= count 0)
    (do
      (Cpu._new0 self ...))
    (do
      (error (.. "No constructor of Cpu takes " (.. count " arguments")))
      (values))))
(fn Cpu.new [...]
  (var self (setmetatable {} Cpu))
  (Cpu._jinit self ...)
  self)
(fn Cpu._new1 [self filePath]
  (Cpu._init_fields self)
  (self:init filePath)
  self)
(fn Cpu._new0 [self]
  (Cpu._init_fields self)
  (self:init self.CPUFILE_pCpu)
  self)
(fn Cpu.init_j1 [self filePath]
  (var lineNumberReader nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:init lineNumberReader filePath)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
            (do
              (self.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Cpu Data: ") "append" ((. (require "allbinary_java") "to_string") self))) self self.commonStrings.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn Cpu.init_j2 [self lineNumberReader filePath]
  (var lineNumberReader lineNumberReader)
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileReader (FileReader.new filePath))
      (set lineNumberReader (LineNumberReader.new fileReader))
      (set self.cpuHashMap_pCpu (: (StdUtil.getInstance) "createHashMap"))
      (if (rawequal lineNumberReader nil)
        (do
          (var fileVector (: (SubDirectory.getInstance) "search" filePath (AbFile.createAbFile (. (FilePathData.getInstance) "PATH_START"))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "OS"))
            (do
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Cpu File BasicArrayList Size: ") "appendint" (fileVector:size))) self self.commonStrings.CONSTRUCTOR)))
          (if (not (pick-values 1 (fileVector:isEmpty)))
            (do
              (var file (fileVector:get 0))
              (set lineNumberReader (LineNumberReader.new (FileReader.new (file:getPath))))))))
      (if (not (rawequal lineNumberReader nil))
        (do
          (var nextLine (lineNumberReader:readLine))
          (while (not (rawequal nextLine nil))
            (var index (- (or (string.find nextLine ":" 1 true) 0) 1))
            (if (>= index 0)
              (do
                (var key (string.sub nextLine (+ 0 1) index))
                (var valueIndex (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
                (var value (string.sub nextLine (+ valueIndex 1) (length nextLine)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.PROCESSOR) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.PROCESSOR value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.VENDORID) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.VENDORID value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.CPUFAMILY) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.CPUFAMILY value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.MODEL) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.MODEL value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.MODELNAME) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.MODELNAME value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.STEPPING) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.STEPPING value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.CPUMHZ) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.CPUMHZ value)))
                (if (>= (- (or (string.find key ((. (require "allbinary_java") "to_string") CpuInfo.CACHESIZE) 1 true) 0) 1) 0)
                  (do
                    (self.cpuHashMap_pCpu:put CpuInfo.CACHESIZE value)))))
            (set nextLine (lineNumberReader:readLine))))))))
  (do
    (if (not (rawequal lineNumberReader nil))
      (do
        (lineNumberReader:close))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn Cpu.init [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:init_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:init_j2 ...))
        (do
          (error (.. "No method init takes " (.. count " arguments")))
          (values))))))
(set Cpu.init__jdispatcher Cpu.init)
(fn Cpu.getProcessor [self]
  (self.cpuHashMap_pCpu:get CpuInfo.PROCESSOR))
(fn Cpu.getVendorId [self]
  (self.cpuHashMap_pCpu:get CpuInfo.VENDORID))
(fn Cpu.getCpuFamily [self]
  (self.cpuHashMap_pCpu:get CpuInfo.CPUFAMILY))
(fn Cpu.getModel [self]
  (self.cpuHashMap_pCpu:get CpuInfo.MODEL))
(fn Cpu.getModelName [self]
  (self.cpuHashMap_pCpu:get CpuInfo.MODELNAME))
(fn Cpu.getStepping [self]
  (self.cpuHashMap_pCpu:get CpuInfo.STEPPING))
(fn Cpu.getCpuSpeed [self]
  (self.cpuHashMap_pCpu:get CpuInfo.CPUMHZ))
(fn Cpu.getCacheSize [self]
  (self.cpuHashMap_pCpu:get CpuInfo.CACHESIZE))
(fn Cpu.compareTo_j1_1 [self cpuInterface]
  true)
(fn Cpu.compareTo_j1_2 [self componentInterface]
  true)
(fn Cpu.compareTo [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:compareTo_j1 ...))
    (do
      (error (.. "No method compareTo takes " (.. count " arguments")))
      (values))))
(set Cpu.compareTo__jdispatcher Cpu.compareTo)
(fn Cpu.compareTo_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "CpuInterface")))
    (do
      (Cpu.compareTo_j1_1 self ...))
    (do
      (Cpu.compareTo_j1_2 self ...))))
(fn Cpu.toString [self]
  (var commonLabels (CommonLabels.getInstance))
  (var commonSeps (CommonSeps.getInstance))
  (var stringMaker (StringMaker.new))
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.PROCESSOR)) "append" commonLabels.COLON_SEP) "append" (self:getProcessor))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.VENDORID)) "append" commonLabels.COLON_SEP) "append" (self:getVendorId))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.CPUFAMILY)) "append" commonLabels.COLON_SEP) "append" (self:getCpuFamily))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.MODEL)) "append" commonLabels.COLON_SEP) "append" (self:getModel))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.MODELNAME)) "append" commonLabels.COLON_SEP) "append" (self:getModelName))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.STEPPING)) "append" commonLabels.COLON_SEP) "append" (self:getStepping))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.CPUMHZ)) "append" commonLabels.COLON_SEP) "append" (self:getCpuSpeed))
  (stringMaker:append commonSeps.NEW_LINE)
  (: (: (stringMaker:append ((. (require "allbinary_java") "to_string") CpuInfo.CACHESIZE)) "append" commonLabels.COLON_SEP) "append" (self:getCacheSize))
  ((. (require "allbinary_java") "to_string") stringMaker))
(do
  (set Cpu.__tostring (fn [self]
      (self:toString))))
Cpu

