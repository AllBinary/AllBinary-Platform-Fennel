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
;; package org.allbinary.logic.io.file.visitor
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BooleanFileVisitor {})
(tset package.loaded "org.allbinary.logic.io.file.visitor.BooleanFileVisitor" BooleanFileVisitor)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var VisitorInterface (java_lazy "org.allbinary.logic.util.visitor.VisitorInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set BooleanFileVisitor.__index BooleanFileVisitor)
(set BooleanFileVisitor.className "BooleanFileVisitor")
(set BooleanFileVisitor.javaClassName "org.allbinary.logic.io.file.visitor.BooleanFileVisitor")
(set BooleanFileVisitor.java_implements " VisitorInterface ")
(set BooleanFileVisitor.java_interfaces (fn []
      [VisitorInterface]))
(fn BooleanFileVisitor._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.filterStringBasicArrayList nil)
    (do
      (set self.filterStringBasicArrayList nil))))
(fn BooleanFileVisitor._jinit [self filterStringBasicArrayList]
  (BooleanFileVisitor._init_fields self)
  (self:setFilterStringBasicArrayList filterStringBasicArrayList)
  (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "Filter BasicArrayList: ") ((. (require "allbinary_java") "to_string") (tostring (self:getFilterStringBasicArrayList)))) self self.commonStrings.CONSTRUCTOR)
  self)
(fn BooleanFileVisitor.new [...]
  (var self (setmetatable {} BooleanFileVisitor))
  (BooleanFileVisitor._jinit self ...)
  self)
(fn BooleanFileVisitor.visit_j1_1 [self anyType]
  (self:visit anyType))
(fn BooleanFileVisitor.visit_j1_2 [self file]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var list_jf (self:getFilterStringBasicArrayList))
  (var size (list_jf:size))
  (var nextFileFilterString nil)
  (for [index 0 (- size 1) &until jf_ret_19]
    (set nextFileFilterString (list_jf:get index))
    (if (self:visit file nextFileFilterString)
      (do
        (set jf_ret_19 true) (set jf_val_19 true))))
  (if jf_ret_19 jf_val_19
    (do
    false)))
(fn BooleanFileVisitor.getFilterStringBasicArrayList [self]
  self.filterStringBasicArrayList)
(fn BooleanFileVisitor.setFilterStringBasicArrayList [self filterStringBasicArrayList]
  (set self.filterStringBasicArrayList filterStringBasicArrayList))
(fn BooleanFileVisitor.visit_j2 [self file fileNameString]
  false)
(fn BooleanFileVisitor.visit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:visit_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:visit_j2 ...))
        (do
          (error (.. "No method visit takes " (.. count " arguments")))
          (values))))))
(set BooleanFileVisitor.visit__jdispatcher BooleanFileVisitor.visit)
(fn BooleanFileVisitor.visit_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbFile")))
    (do
      (BooleanFileVisitor.visit_j1_2 self ...))
    (do
      (BooleanFileVisitor.visit_j1_1 self ...))))
BooleanFileVisitor

