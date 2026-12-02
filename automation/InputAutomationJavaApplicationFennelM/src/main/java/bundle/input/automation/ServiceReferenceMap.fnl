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
;; package bundle.input.automation
(var ServiceReferenceMap {})
(tset package.loaded "bundle.input.automation.ServiceReferenceMap" ServiceReferenceMap)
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
(var Collection (java_lazy "java.util.Collection"))
(var Map (java_lazy "java.util.Map"))
(var Set (java_lazy "java.util.Set"))
(var ServiceReference (java_lazy "org.osgi.framework.ServiceReference"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set ServiceReferenceMap.__index ServiceReferenceMap)
(set ServiceReferenceMap.className "ServiceReferenceMap")
(set ServiceReferenceMap.javaClassName "bundle.input.automation.ServiceReferenceMap")
(set ServiceReferenceMap.java_implements " Map ")
(do
  (set ServiceReferenceMap.java_interfaces (fn []
      [Map])))
(fn ServiceReferenceMap._init_fields [self]
  (if (= self.serviceReference nil)
    (do
      (set self.serviceReference nil))))
(fn ServiceReferenceMap._jinit [self serviceReference]
  (ServiceReferenceMap._init_fields self)
  (set self.serviceReference serviceReference)
  self)
(fn ServiceReferenceMap.new [...]
  (var self (setmetatable {} ServiceReferenceMap))
  (ServiceReferenceMap._jinit self ...)
  self)
(fn ServiceReferenceMap.size [self]
  (- 1))
(fn ServiceReferenceMap.isEmpty [self]
  false)
(fn ServiceReferenceMap.containsKey [self key]
  false)
(fn ServiceReferenceMap.containsValue [self value]
  false)
(fn ServiceReferenceMap.get [self key]
  (self.serviceReference:getProperty key))
(fn ServiceReferenceMap.put [self key value]
  nil)
(fn ServiceReferenceMap.remove [self key]
  nil)
(fn ServiceReferenceMap.putAll [self m] nil)
(fn ServiceReferenceMap.clear [self] nil)
(fn ServiceReferenceMap.keySet [self]
  (var keyStringArray (self.serviceReference:getPropertyKeys))
  nil)
(tset ServiceReferenceMap "values" (fn [self]
  nil))
(fn ServiceReferenceMap.entrySet [self]
  nil)
(fn ServiceReferenceMap.toString [map]
  (var stringBuffer (StringMaker.new))
  (tostring stringBuffer))
ServiceReferenceMap

