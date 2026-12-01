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
;; package org.allbinary.media.graphics.geography.pathfinding
(var PathCacheFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory" PathCacheFactory)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set PathCacheFactory.__index PathCacheFactory)
(set PathCacheFactory.className "PathCacheFactory")
(set PathCacheFactory.javaClassName "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory")
(fn PathCacheFactory._init_fields [self]
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance))
  (set self.hashtable (: (StdUtil.getInstance) "createHashtable")))
(fn PathCacheFactory._jinit [self]
  (PathCacheFactory._init_fields self)
  self)
(fn PathCacheFactory.new [...]
  (var self (setmetatable {} PathCacheFactory))
  (PathCacheFactory._jinit self ...)
  self)
(fn PathCacheFactory.getInstance []
  PathCacheFactory.pathFactory)
(fn PathCacheFactory.getSize [self]
  (self.hashtable:size))
(fn PathCacheFactory.add [self pathId list_jf]
  (self.hashtable:put pathId list_jf)
  (values))
(fn PathCacheFactory.remove [self pathId]
  (self.hashtable:remove pathId)
  (values))
(fn PathCacheFactory.removeAll [self]
  (self.hashtable:clear)
  (if (> (self.hashtable:size) 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Did not clear") 0))))
(fn PathCacheFactory.getOrCreate [self pathIdInteger]
  (var listCanBeNull (self.hashtable:get pathIdInteger))
  (if (rawequal listCanBeNull nil)
    (do
      (set listCanBeNull (self.basicArrayListUtil:getImmutableInstance))))
  listCanBeNull)
(set PathCacheFactory.pathFactory (PathCacheFactory.new))
PathCacheFactory

