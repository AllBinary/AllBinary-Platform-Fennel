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
;; package org.allbinary.logic.util.queue
(var BasicQueue {})
(tset package.loaded "org.allbinary.logic.util.queue.BasicQueue" BasicQueue)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set BasicQueue.__index BasicQueue)
(set BasicQueue.className "BasicQueue")
(set BasicQueue.javaClassName "org.allbinary.logic.util.queue.BasicQueue")
(fn BasicQueue._init_fields [self]
  (set self.queueVector (BasicArrayListD.new)))
(fn BasicQueue._jinit [self]
  (BasicQueue._init_fields self)
  self)
(fn BasicQueue.new [...]
  (var self (setmetatable {} BasicQueue))
  (BasicQueue._jinit self ...)
  self)
(fn BasicQueue.offer [self anyType]
  (self.queueVector:add anyType)
  true)
(fn BasicQueue.remove [self anyType]
  (self.queueVector:remove anyType)
  (values))
(fn BasicQueue.removeLast [self]
  (var anyType (self.queueVector:get (- (self.queueVector:size) 1)))
  (self.queueVector:remove anyType)
  anyType)
BasicQueue

