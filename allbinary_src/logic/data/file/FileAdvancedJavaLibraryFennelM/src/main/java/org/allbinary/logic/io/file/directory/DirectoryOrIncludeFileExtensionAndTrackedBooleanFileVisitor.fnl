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
;; package org.allbinary.logic.io.file.directory
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {})
(tset package.loaded "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)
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
(var GitProcessHelper (java_lazy "org.allbinary.java.runtime.process.git.GitProcessHelper"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var CommonDataFileStrings (java_lazy "org.allbinary.logic.io.file.CommonDataFileStrings"))
(var IncludeFileExtensionsBooleanFileVisitor (require "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TrackedStrings (java_lazy "org.allbinary.logic.io.file.directory.TrackedStrings"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.__index DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor)
(set DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.className "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor")
(set DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.javaClassName "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor")
(setmetatable DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {"__index" IncludeFileExtensionsBooleanFileVisitor})
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields [self]
  (set self.trackedStrings (TrackedStrings.getInstance))
  (set self.gitProcessHelper (GitProcessHelper.getInstance))
  (if (= self.includesString nil)
    (do
      (set self.includesString nil))))
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new1 self ...)) (= count 2)
    (do
      (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new2 self ...))
    (do
      (error (.. "No constructor of DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor takes " (.. count " arguments")))
      (values))))
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new [...]
  (var self (setmetatable {} DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor))
  (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._jinit self ...)
  self)
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new1 [self filterStringBasicArrayList]
  (java_super_init IncludeFileExtensionsBooleanFileVisitor self filterStringBasicArrayList)
  (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields self)
  (set self.includesString nil)
  self)
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._new2 [self filterStringBasicArrayList includesString]
  (java_super_init IncludeFileExtensionsBooleanFileVisitor self filterStringBasicArrayList)
  (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor._init_fields self)
  (set self.includesString includesString)
  self)
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit_j1 [self file]
  (if (file:isDirectory)
    (do
      true)
    (do
      (if (or (rawequal self.includesString nil) (>= (: (file:getAbsolutePath) "indexOf" self.includesString) 0))
        (do
          ((java_super IncludeFileExtensionsBooleanFileVisitor "visit" 1) self file))
        (do
          false)))))
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit_j2 [self file fileNameString]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var filePath (file:getPath))
  (if ((java_super IncludeFileExtensionsBooleanFileVisitor "visit" 2) self file fileNameString)
    (do
      (if (not (or (or (not= (string.find filePath self.trackedStrings.APPLICATION 1 true) nil) (not= (string.find filePath self.trackedStrings.APP 1 true) nil)) (not= (string.find filePath self.trackedStrings.HTML_TEMP 1 true) nil)))
        (do
          (if (not (or (not= (string.find filePath self.trackedStrings.TARGET_PATH_WINDOWS 1 true) nil) (not= (string.find filePath self.trackedStrings.TARGET_PATH_UNIX 1 true) nil)))
            (do
              (if (self.gitProcessHelper:isTracked file)
                (do
                  (set jf_ret_27 true) (set jf_val_27 true)))))))))
  (if jf_ret_27 jf_val_27
    (do
    false)))
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:visit_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:visit_j2 ...))
        (do
          (var parent (. (getmetatable DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor) "__index"))
          (if parent.visit
            (do
              (parent.visit self ...))
            (do
              (error (.. "No method visit takes " (.. count " arguments")))
              (values))))))))
(set DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit__jdispatcher DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.visit)
(fn DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.main [args]
  (var commonFileStrings (CommonDataFileStrings.getInstance))
  (var list_jf (BasicArrayListD.new))
  (list_jf:add commonFileStrings.JAVA)
  (var filePath "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java")
  (var result (: (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new list_jf) "visit" (AbFile.createAbFileFromRawPath filePath)))
  (print (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") filePath) ((. (require "allbinary_java") "to_string") " is Tracked: "))) ((. (require "allbinary_java") "to_string") result)))
  (values))
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor

