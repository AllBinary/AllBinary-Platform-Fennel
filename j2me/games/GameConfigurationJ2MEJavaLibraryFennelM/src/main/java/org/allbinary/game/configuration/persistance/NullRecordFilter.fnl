;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.configuration.persistance
(var NullRecordFilter {})
(tset package.loaded "org.allbinary.game.configuration.persistance.NullRecordFilter" NullRecordFilter)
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
(var RecordFilter (java_lazy "javax.microedition.rms.RecordFilter"))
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
(set NullRecordFilter.__index NullRecordFilter)
(set NullRecordFilter.className "NullRecordFilter")
(set NullRecordFilter.javaClassName "org.allbinary.game.configuration.persistance.NullRecordFilter")
(set NullRecordFilter.java_implements " RecordFilter ")
(do
  (set NullRecordFilter.java_interfaces (fn []
      [RecordFilter])))
(fn NullRecordFilter._jinit [self]
  self)
(fn NullRecordFilter.new []
  (NullRecordFilter._jinit (setmetatable {} NullRecordFilter)))
(fn NullRecordFilter.matches [self candidate]
  true)
(set NullRecordFilter.NULL_RECORD_FILTER (NullRecordFilter.new))
NullRecordFilter

