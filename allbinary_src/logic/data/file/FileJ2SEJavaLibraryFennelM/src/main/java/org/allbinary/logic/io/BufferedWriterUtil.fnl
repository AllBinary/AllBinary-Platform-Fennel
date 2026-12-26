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
;; package org.allbinary.logic.io
(var BufferedWriterUtil {})
(tset package.loaded "org.allbinary.logic.io.BufferedWriterUtil" BufferedWriterUtil)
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
(var BufferedWriter (java_lazy "java.io.BufferedWriter"))
(var FileWriter (java_lazy "java.io.FileWriter"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set BufferedWriterUtil.__index BufferedWriterUtil)
(set BufferedWriterUtil.className "BufferedWriterUtil")
(set BufferedWriterUtil.javaClassName "org.allbinary.logic.io.BufferedWriterUtil")
(fn BufferedWriterUtil._init_fields [self]
  (set self.logUtil_pBufferedWriterUtil (LogUtil.getInstance))
  (set self.commonStrings_pBufferedWriterUtil (CommonStrings.getInstance))
  (set self.commonLabels_pBufferedWriterUtil (CommonLabels.getInstance))
  (set self.REMOVING_OLD_pBufferedWriterUtil "Remove old for overwriting: "))
(fn BufferedWriterUtil._jinit [self]
  (BufferedWriterUtil._init_fields self)
  self)
(fn BufferedWriterUtil.new []
  (BufferedWriterUtil._jinit (setmetatable {} BufferedWriterUtil)))
(fn BufferedWriterUtil.getInstance []
  BufferedWriterUtil.instance_f)
(fn BufferedWriterUtil.overwrite_j2_1 [self path data]
  (var abFile (AbFile.createAbFile path))
  (if (abFile:exists)
    (do
      (self.logUtil_pBufferedWriterUtil:putF (.. ((. (require "allbinary_java") "to_string") self.REMOVING_OLD_pBufferedWriterUtil) ((. (require "allbinary_java") "to_string") path)) self self.commonStrings_pBufferedWriterUtil.CREATE)
      (abFile:delete))
    (do
      (var name (: (AbPathData.getInstance) "removeNameFromPath" path))
      (var abFileDirectory (AbFile.createAbFile name))
      (if (abFileDirectory:exists)
        nil
        (do
          (var stringBuilder (StringMaker.new))
          (self.logUtil_pBufferedWriterUtil:putF ((. (require "allbinary_java") "to_string") (: (: (stringBuilder:append self.commonStrings_pBufferedWriterUtil.CREATE) "append" self.commonLabels_pBufferedWriterUtil.COLON_SEP) "append" name)) self self.commonStrings_pBufferedWriterUtil.CREATE)
          (var result (abFileDirectory:mkdirs))
          (stringBuilder:delete 0 (: stringBuilder "length"))
          (self.logUtil_pBufferedWriterUtil:putF ((. (require "allbinary_java") "to_string") (: (stringBuilder:append self.commonLabels_pBufferedWriterUtil.RESULT_) "appendboolean" result)) self self.commonStrings_pBufferedWriterUtil.CREATE)))))
  (self:write abFile data)
  (values))
(fn BufferedWriterUtil.overwrite_j2_2 [self abFile data]
  (if (abFile:exists)
    (do
      (self.logUtil_pBufferedWriterUtil:putF (.. ((. (require "allbinary_java") "to_string") self.REMOVING_OLD_pBufferedWriterUtil) ((. (require "allbinary_java") "to_string") (abFile:getPath))) self self.commonStrings_pBufferedWriterUtil.CREATE)
      (abFile:delete))
    (do
      (var name (: (AbPathData.getInstance) "removeNameFromPath" (abFile:getAbsolutePath)))
      (var abFileDirectory (AbFile.createAbFile name))
      (if (abFileDirectory:exists)
        nil
        (do
          (var stringBuilder (StringMaker.new))
          (self.logUtil_pBufferedWriterUtil:putF ((. (require "allbinary_java") "to_string") (: (: (stringBuilder:append self.commonStrings_pBufferedWriterUtil.CREATE) "append" self.commonLabels_pBufferedWriterUtil.COLON_SEP) "append" name)) self self.commonStrings_pBufferedWriterUtil.CREATE)
          (var result (abFileDirectory:mkdirs))
          (stringBuilder:delete 0 (: stringBuilder "length"))
          (self.logUtil_pBufferedWriterUtil:putF ((. (require "allbinary_java") "to_string") (: (stringBuilder:append self.commonLabels_pBufferedWriterUtil.RESULT_) "appendboolean" result)) self self.commonStrings_pBufferedWriterUtil.CREATE)))))
  (self:write abFile data)
  (values))
(fn BufferedWriterUtil.overwrite [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:overwrite_j2 ...))
    (do
      (error (.. "No method overwrite takes " (.. count " arguments")))
      (values))))
(set BufferedWriterUtil.overwrite__jdispatcher BufferedWriterUtil.overwrite)
(fn BufferedWriterUtil.overwrite_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string")))
    (do
      (BufferedWriterUtil.overwrite_j2_1 self ...))
    (do
      (BufferedWriterUtil.overwrite_j2_2 self ...))))
(fn BufferedWriterUtil.write [self abFile data]
  (var fileOut (BufferedWriter.new (FileWriter.new (AbFileNativeUtil.get abFile))))
  (fileOut:write data 0 (length data))
  (fileOut:newLine)
  (fileOut:flush)
  (values))
(set BufferedWriterUtil.instance_f (BufferedWriterUtil.new))
BufferedWriterUtil

