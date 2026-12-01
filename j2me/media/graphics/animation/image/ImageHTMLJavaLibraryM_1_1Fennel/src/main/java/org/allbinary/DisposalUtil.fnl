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
;; package org.allbinary
(var DisposalUtil {})
(tset package.loaded "org.allbinary.DisposalUtil" DisposalUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Resource (java_lazy "org.eclipse.swt.graphics.Resource"))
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
(set DisposalUtil.__index DisposalUtil)
(set DisposalUtil.className "DisposalUtil")
(set DisposalUtil.javaClassName "org.allbinary.DisposalUtil")
(fn DisposalUtil._jinit [self]
  self)
(fn DisposalUtil.new []
  (DisposalUtil._jinit (setmetatable {} DisposalUtil)))
(fn DisposalUtil.getInstance []
  DisposalUtil.instance_f)
(fn DisposalUtil.disposeImage [self image] nil)
(fn DisposalUtil.disposeResource [self resource]
  (if (not (pick-values 1 (resource:isDisposed)))
    (do
      (resource:dispose))))
(set DisposalUtil.instance_f (DisposalUtil.new))
DisposalUtil

