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
;; package org.allbinary.business.category.store.theme
(var StoreThemeCategoriesView {})
(tset package.loaded "org.allbinary.business.category.store.theme.StoreThemeCategoriesView" StoreThemeCategoriesView)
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
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var StoreThemeCategoryInterface (java_lazy "org.allbinary.business.category.store.theme.StoreThemeCategoryInterface"))
(var StoreThemeCategoryView (java_lazy "org.allbinary.business.category.store.theme.StoreThemeCategoryView"))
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
(set StoreThemeCategoriesView.__index StoreThemeCategoriesView)
(set StoreThemeCategoriesView.className "StoreThemeCategoriesView")
(set StoreThemeCategoriesView.javaClassName "org.allbinary.business.category.store.theme.StoreThemeCategoriesView")
(set StoreThemeCategoriesView.java_implements " DomNodeInterface ")
(do
  (set StoreThemeCategoriesView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreThemeCategoriesView._init_fields [self]
  (if (= self.categoryInterface nil)
    (do
      (set self.categoryInterface nil))))
(fn StoreThemeCategoriesView._jinit [self categoryInterface]
  (StoreThemeCategoriesView._init_fields self)
  (set self.categoryInterface categoryInterface)
  self)
(fn StoreThemeCategoriesView.new [...]
  (var self (setmetatable {} StoreThemeCategoriesView))
  (StoreThemeCategoriesView._jinit self ...)
  self)
(fn StoreThemeCategoriesView.toXmlNode [self document]
  (var node (: (StoreThemeCategoryView.new self.categoryInterface) "toXmlNode" document))
  (var childArray (: (self.categoryInterface:getChildNodes) "toArray"))
  (var size (or childArray.n (length childArray)))
  (for [i 0 (- size 1)]
    (var childCategoryInterface (. childArray (+ i 1)))
    (var childCategoryNode (: (StoreThemeCategoriesView.new childCategoryInterface) "toXmlNode" document))
    (node:appendChild childCategoryNode))
  node)
StoreThemeCategoriesView

