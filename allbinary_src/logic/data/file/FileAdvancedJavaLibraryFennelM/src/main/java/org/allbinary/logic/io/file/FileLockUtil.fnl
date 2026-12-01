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
;; package org.allbinary.logic.io.file
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FileLockUtil {})
(tset package.loaded "org.allbinary.logic.io.file.FileLockUtil" FileLockUtil)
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
(var FileChannel (java_lazy "java.nio.channels.FileChannel"))
(var FileLock (java_lazy "java.nio.channels.FileLock"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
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
(set FileLockUtil.__index FileLockUtil)
(set FileLockUtil.className "FileLockUtil")
(set FileLockUtil.javaClassName "org.allbinary.logic.io.file.FileLockUtil")
(fn FileLockUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn FileLockUtil.getInstance []
  FileLockUtil.instance_f)
(fn FileLockUtil._jinit [self]
  (FileLockUtil._init_fields self)
  self)
(fn FileLockUtil.new [...]
  (var self (setmetatable {} FileLockUtil))
  (FileLockUtil._jinit self ...)
  self)
(fn FileLockUtil.getAll [self vector isReturnOnFailure]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var fileLockVector (BasicArrayListD.new))
  (var size (vector:size))
  (for [index 0 (- size 1) &until jf_ret_18]
    (var file (vector:get index))
    (var fileLock (self:getLock file))
    (if (not (rawequal fileLock nil))
      (do
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "File Lock Obtained: ") ((. (require "allbinary_java") "to_string") (file:getAbsolutePath))) self "getAll")
        (fileLockVector:add fileLock)) isReturnOnFailure
      (do
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Total Locks Obtained: ") ((. (require "allbinary_java") "to_string") (fileLockVector:size))) self "getAll")
        (set jf_ret_18 true) (set jf_val_18 fileLockVector))))
  (if jf_ret_18 jf_val_18
    (do
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Total Locks Obtained: ") ((. (require "allbinary_java") "to_string") (fileLockVector:size))) self "getAll")
    fileLockVector)))
(fn FileLockUtil.getAllPossible [self vector]
  (self:getAll vector false))
(fn FileLockUtil.getAllOrNone [self vector]
  (var fileLockVector (self:getAll vector true))
  (if (not (rawequal (vector:size) (fileLockVector:size)))
    (do
      (BasicArrayListD.new))
    (do
      fileLockVector)))
(fn FileLockUtil.getLock_j1_1 [self file]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self:getLock (AbFileOutputStream.createFromAbFileAppend file true)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Exception returns null" self "getLock" e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLockUtil.getLock_j1_2 [self fileOutputStream]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileLock (self:getLock (fileOutputStream:getChannel)))
      (do
        (values "__jreturn" fileLock)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Exception returns null" self "getLock" e)
      nil)
    (do
      (do
        (self.logUtil:putF "Finally - Closing FileOutputStream" self "getLock")
        (: (StreamUtil.getInstance) "close" fileOutputStream))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLockUtil.getLock_j1_3 [self fileChannel]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileLock (fileChannel:tryLock))
      (do
        (values "__jreturn" fileLock)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Exception returns null" self "getLock" e)
      nil)
    (do
      (do
        (self.logUtil:putF "Finally - Closing FileChannel" self "getLock")
        (fileChannel:close))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn FileLockUtil.getLock [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getLock_j1 ...))
    (do
      (error (.. "No method getLock takes " (.. count " arguments")))
      (values))))
(set FileLockUtil.getLock__jdispatcher FileLockUtil.getLock)
(fn FileLockUtil.getLock_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbFile")))
    (do
      (FileLockUtil.getLock_j1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "AbFileOutputStream")))
        (do
          (FileLockUtil.getLock_j1_2 self ...))
        (do
          (FileLockUtil.getLock_j1_3 self ...))))))
(set FileLockUtil.instance_f (FileLockUtil.new))
FileLockUtil

