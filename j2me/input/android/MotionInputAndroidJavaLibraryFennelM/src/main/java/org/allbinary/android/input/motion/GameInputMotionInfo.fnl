;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion
(var GameInputMotionInfo {})
(tset package.loaded "org.allbinary.android.input.motion.GameInputMotionInfo" GameInputMotionInfo)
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
(set GameInputMotionInfo.__index GameInputMotionInfo)
(set GameInputMotionInfo.className "GameInputMotionInfo")
(set GameInputMotionInfo.javaClassName "org.allbinary.android.input.motion.GameInputMotionInfo")
(fn GameInputMotionInfo._init_fields [self]
  (if (= self.MAX_API nil)
    (do
      (set self.MAX_API 0)))
  (if (= self.MAX_POINTERS nil)
    (do
      (set self.MAX_POINTERS 0))))
(fn GameInputMotionInfo._jinit [self maxApi maxPointers]
  (GameInputMotionInfo._init_fields self)
  (set self.MAX_API maxApi)
  (set self.MAX_POINTERS maxPointers)
  self)
(fn GameInputMotionInfo.new [...]
  (var self (setmetatable {} GameInputMotionInfo))
  (GameInputMotionInfo._jinit self ...)
  self)
GameInputMotionInfo

