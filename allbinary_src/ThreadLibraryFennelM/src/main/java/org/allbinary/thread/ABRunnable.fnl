;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var ABRunnable {})
(tset package.loaded "org.allbinary.thread.ABRunnable" ABRunnable)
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
(var RunnableInterface (require "org.allbinary.thread.RunnableInterface"))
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
(set ABRunnable.__index ABRunnable)
(set ABRunnable.className "ABRunnable")
(set ABRunnable.javaClassName "org.allbinary.thread.ABRunnable")
(set ABRunnable.java_implements " RunnableInterface ")
(do
  (set ABRunnable.java_interfaces (fn []
      [RunnableInterface])))
(fn ABRunnable._init_fields [self]
  (set self.running false))
(fn ABRunnable._jinit [self]
  (ABRunnable._init_fields self)
  self)
(fn ABRunnable.new []
  (ABRunnable._jinit (setmetatable {} ABRunnable)))
(fn ABRunnable.setThread [self thread] nil)
(fn ABRunnable.isRunning [self]
  self.running)
(fn ABRunnable.setRunning [self running]
  (set self.running running))
(fn ABRunnable.run [self] nil)
(fn ABRunnable.getType [self]
  (- 1))
ABRunnable

