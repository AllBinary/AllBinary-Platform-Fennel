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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoHttpInterface {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface" TransformInfoHttpInterface)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var TransformInfoInterface (require "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoHttpInterface.__index TransformInfoHttpInterface)
(set TransformInfoHttpInterface.className "TransformInfoHttpInterface")
(set TransformInfoHttpInterface.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface")
(setmetatable TransformInfoHttpInterface {"__index" TransformInfoInterface})
(do
  (set TransformInfoHttpInterface.java_interfaces (fn []
      [TransformInfoInterface])))
(fn TransformInfoHttpInterface.getWeblisketSession [self]
  (error "abstract method getWeblisketSession")
  (values))
(fn TransformInfoHttpInterface.getPageContext [self]
  (error "abstract method getPageContext")
  (values))
(fn TransformInfoHttpInterface.getPropertiesHashMap [self]
  (error "abstract method getPropertiesHashMap")
  (values))
TransformInfoHttpInterface

