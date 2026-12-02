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
;; package org.allbinary.input.automation.module.generic.configuration.profile
(var GenericProfileDataWorkerTypeInterface {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface" GenericProfileDataWorkerTypeInterface)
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
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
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
(set GenericProfileDataWorkerTypeInterface.__index GenericProfileDataWorkerTypeInterface)
(set GenericProfileDataWorkerTypeInterface.className "GenericProfileDataWorkerTypeInterface")
(set GenericProfileDataWorkerTypeInterface.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface")
(fn GenericProfileDataWorkerTypeInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn GenericProfileDataWorkerTypeInterface.setName [self name]
  (error "abstract method setName")
  (values))
(fn GenericProfileDataWorkerTypeInterface.toString [self]
  (error "abstract method toString")
  (values))
(do
  (set GenericProfileDataWorkerTypeInterface.__tostring (fn [self]
      (self:toString))))
(fn GenericProfileDataWorkerTypeInterface.toXmlNode [self document]
  (error "abstract method toXmlNode")
  (values))
GenericProfileDataWorkerTypeInterface

