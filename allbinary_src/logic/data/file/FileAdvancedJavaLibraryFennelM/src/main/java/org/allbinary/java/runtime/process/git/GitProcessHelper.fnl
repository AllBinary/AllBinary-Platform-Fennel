;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.java.runtime.process.git
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GitProcessHelper {})
(tset package.loaded "org.allbinary.java.runtime.process.git.GitProcessHelper" GitProcessHelper)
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
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var StandardCharsets (java_lazy "java.nio.charset.StandardCharsets"))
(var ArrayList (java_lazy "java.util.ArrayList"))
(var List (java_lazy "java.util.List"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
(var TrackedStrings (java_lazy "org.allbinary.logic.io.file.directory.TrackedStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set GitProcessHelper.__index GitProcessHelper)
(set GitProcessHelper.className "GitProcessHelper")
(set GitProcessHelper.javaClassName "org.allbinary.java.runtime.process.git.GitProcessHelper")
(fn GitProcessHelper._init_fields [self]
  (set self.trackedStrings_pGitProcessHelper (TrackedStrings.getInstance)))
(fn GitProcessHelper.getInstance []
  GitProcessHelper.instance_f)
(fn GitProcessHelper._jinit [self]
  (GitProcessHelper._init_fields self)
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var THIS_IS_SLOW "This is slow consider path exclusion instead")
  (logUtil:putF THIS_IS_SLOW self commonStrings.CONSTRUCTOR)
  self)
(fn GitProcessHelper.new [...]
  (var self (setmetatable {} GitProcessHelper))
  (GitProcessHelper._jinit self ...)
  self)
(fn GitProcessHelper.trackedFiles_j2 [self rootAsString pathspec]
  (self:trackedFiles rootAsString pathspec ".java"))
(fn GitProcessHelper.trackedFiles_j3 [self rootAsString pathspec suffix]
  (var process (: (: (ProcessBuilder.new self.trackedStrings_pGitProcessHelper.GIT_COMMAND self.trackedStrings_pGitProcessHelper.CHANGE_DIRECTORY_OPTION rootAsString self.trackedStrings_pGitProcessHelper.LIST_FILES_COMMAND self.trackedStrings_pGitProcessHelper.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE self.trackedStrings_pGitProcessHelper.PATHSPEC_SEPARATOR pathspec) "redirectError" ProcessBuilder.Redirect.INHERIT) "start"))
  (var output (: (process:getInputStream) "readAllBytes"))
  (var exitCode (process:waitFor))
  (if (not (rawequal exitCode 0))
    (do
      (error ((. (require "java.lang.IllegalStateException") "new") ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "git ls-files failed for ") "append" rootAsString) "append" " with exit code ") "appendint" exitCode))) 0)))
  (var files (ArrayList.new))
  (var start 0)
  (var relativePath nil)
  (for [index 0 (- (or output.n (length output)) 1)]
    (if (rawequal (. output (+ index 1)) 0)
      (do
        (set relativePath ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) output start (- (band (+ (- index start) 0x80000000) 0xFFFFFFFF) 0x80000000) StandardCharsets.UTF_8))
        (if (or (= suffix "") (= (string.sub relativePath (- (length suffix))) suffix))
          (do
            (files:add relativePath)))
        (set start (+ index 1)))))
  files)
(fn GitProcessHelper.trackedFiles [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:trackedFiles_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:trackedFiles_j3 ...))
        (do
          (error (.. "No method trackedFiles takes " (.. count " arguments")))
          (values))))))
(set GitProcessHelper.trackedFiles__jdispatcher GitProcessHelper.trackedFiles)
(fn GitProcessHelper.isTracked [self file]
  (var jf_ret_36 false)
  (var jf_val_36 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var nativeFile (AbFileNativeUtil.get file))
      (var parentFile (nativeFile:getParentFile))
      (var process (: (: (ProcessBuilder.new self.trackedStrings_pGitProcessHelper.GIT_COMMAND self.trackedStrings_pGitProcessHelper.CHANGE_DIRECTORY_OPTION (parentFile:getPath) self.trackedStrings_pGitProcessHelper.LIST_FILES_COMMAND self.trackedStrings_pGitProcessHelper.ERROR_UNMATCH_OPTION self.trackedStrings_pGitProcessHelper.PATHSPEC_SEPARATOR (nativeFile:getName)) "redirectErrorStream" true) "start"))
      (: (process:getInputStream) "readAllBytes")
      (do
        (values "__jreturn" (rawequal (process:waitFor) 0))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_36 true) (set jf_val_36 false)))))
  (if jf_ret_36 jf_val_36
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(set GitProcessHelper.instance_f (GitProcessHelper.new))
GitProcessHelper

