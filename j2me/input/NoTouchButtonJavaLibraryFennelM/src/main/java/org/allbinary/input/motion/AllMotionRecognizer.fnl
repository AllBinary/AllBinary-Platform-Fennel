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
;; package org.allbinary.input.motion
(var AllMotionRecognizer {})
(tset package.loaded "org.allbinary.input.motion.AllMotionRecognizer" AllMotionRecognizer)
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
(set AllMotionRecognizer.__index AllMotionRecognizer)
(set AllMotionRecognizer.className "AllMotionRecognizer")
(set AllMotionRecognizer.javaClassName "org.allbinary.input.motion.AllMotionRecognizer")
(fn AllMotionRecognizer._init_fields [self]
  (if (= self.id nil)
    (do
      (set self.id 0))))
(fn AllMotionRecognizer._jinit [self]
  (AllMotionRecognizer._init_fields self)
  (set self.id ((fn []
      (var value AllMotionRecognizer.index)
      (set AllMotionRecognizer.index (+ value 1))
      value)))
  self)
(fn AllMotionRecognizer.new [...]
  (var self (setmetatable {} AllMotionRecognizer))
  (AllMotionRecognizer._jinit self ...)
  self)
(fn AllMotionRecognizer.processStartMotionEvent [self x y deviceId modifiers] nil)
(fn AllMotionRecognizer.processEndMotionEvent [self x y deviceId modifiers] nil)
(fn AllMotionRecognizer.processDraggedMotionEvent [self x y deviceId modifiers] nil)
(fn AllMotionRecognizer.processMovedMotionEvent [self x y deviceId modifiers] nil)
(fn AllMotionRecognizer.processScrolledMotionEvent [self x y deviceId modifiers] nil)
(fn AllMotionRecognizer.getId [self]
  self.id)
(set AllMotionRecognizer.index 0)
AllMotionRecognizer

