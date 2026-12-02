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
;; package views.generic.inventory
(var InventorySearchLoopInfo {})
(tset package.loaded "views.generic.inventory.InventorySearchLoopInfo" InventorySearchLoopInfo)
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
(set InventorySearchLoopInfo.__index InventorySearchLoopInfo)
(set InventorySearchLoopInfo.className "InventorySearchLoopInfo")
(set InventorySearchLoopInfo.javaClassName "views.generic.inventory.InventorySearchLoopInfo")
(fn InventorySearchLoopInfo._init_fields [self]
  (set self.lastPage (- 1))
  (set self.currentPage (- 1))
  (set self.numberOfResultsOnCurrentPage 0)
  (set self.numberOfResults 0)
  (set self.CURRENT "current: ")
  (set self.NUM " num: ")
  (set self.LAST " last: "))
(fn InventorySearchLoopInfo._jinit [self]
  (InventorySearchLoopInfo._init_fields self)
  self)
(fn InventorySearchLoopInfo.new []
  (InventorySearchLoopInfo._jinit (setmetatable {} InventorySearchLoopInfo)))
(fn InventorySearchLoopInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.CURRENT)
  (stringBuffer:appendint self.currentPage)
  (stringBuffer:append self.NUM)
  (stringBuffer:appendint self.numberOfResults)
  (stringBuffer:append self.LAST)
  (stringBuffer:appendint self.lastPage)
  (tostring stringBuffer))
(do
  (set InventorySearchLoopInfo.__tostring (fn [self]
      (self:toString))))
InventorySearchLoopInfo

