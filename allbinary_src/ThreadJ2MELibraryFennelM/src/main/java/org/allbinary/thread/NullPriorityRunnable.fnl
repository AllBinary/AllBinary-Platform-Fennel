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
;; package org.allbinary.thread
(var NullPriorityRunnable {})
(tset package.loaded "org.allbinary.thread.NullPriorityRunnable" NullPriorityRunnable)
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
(var PriorityRunnable (require "org.allbinary.thread.PriorityRunnable"))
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
(set NullPriorityRunnable.__index NullPriorityRunnable)
(set NullPriorityRunnable.className "NullPriorityRunnable")
(set NullPriorityRunnable.javaClassName "org.allbinary.thread.NullPriorityRunnable")
(set NullPriorityRunnable.java_implements " PriorityRunnable ")
(do
  (set NullPriorityRunnable.java_interfaces (fn []
      [PriorityRunnable])))
(fn NullPriorityRunnable._jinit [self]
  self)
(fn NullPriorityRunnable.new []
  (NullPriorityRunnable._jinit (setmetatable {} NullPriorityRunnable)))
(fn NullPriorityRunnable.getPriority [self]
  0)
(fn NullPriorityRunnable.isDone [self]
  true)
(fn NullPriorityRunnable.reset [self] nil)
(fn NullPriorityRunnable.run [self] nil)
NullPriorityRunnable

