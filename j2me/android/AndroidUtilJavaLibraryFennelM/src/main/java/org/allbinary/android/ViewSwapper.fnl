;; Generated Code Do Not Modify
;; package org.allbinary.android
(var ViewSwapper {})
(tset package.loaded "org.allbinary.android.ViewSwapper" ViewSwapper)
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
(var Activity (java_lazy "android.app.Activity"))
(var View (java_lazy "android.view.View"))
(var ViewGroup (java_lazy "android.view.ViewGroup"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set ViewSwapper.__index ViewSwapper)
(set ViewSwapper.className "ViewSwapper")
(set ViewSwapper.javaClassName "org.allbinary.android.ViewSwapper")
(fn ViewSwapper._init_fields [self]
  (if (= self.rootViewId nil)
    (do
      (set self.rootViewId 0)))
  (if (= self.activity nil)
    (do
      (set self.activity nil)))
  (set self.currentMainViewId (- 1))
  (set self.mainViewArray ViewSwapper.NULL_VIEW_ARRAY)
  (set self.topViewArray ViewSwapper.NULL_VIEW_ARRAY))
(fn ViewSwapper._jinit [self activity rootViewId]
  (ViewSwapper._init_fields self)
  (set self.activity activity)
  (set self.rootViewId rootViewId)
  self)
(fn ViewSwapper.new [...]
  (var self (setmetatable {} ViewSwapper))
  (ViewSwapper._jinit self ...)
  self)
(fn ViewSwapper.setMainViews [self viewArray]
  (set self.mainViewArray viewArray))
(fn ViewSwapper.setTopViewArray [self topViewArray]
  (set self.topViewArray topViewArray))
(fn ViewSwapper.setMainView [self id]
  (var viewGroup (self.activity:findViewById self.rootViewId))
  (if (not (rawequal id self.currentMainViewId))
    (do
      (for [index 0 (- (or self.topViewArray.n (length self.topViewArray)) 1)]
        (viewGroup:removeView (. self.topViewArray (+ index 1))))
      (for [index 0 (- (or self.mainViewArray.n (length self.mainViewArray)) 1)]
        (if (not (rawequal id (: (. self.mainViewArray (+ index 1)) "getId")))
          (do
            (viewGroup:removeView (. self.mainViewArray (+ index 1))))))
      (for [index 0 (- (or self.mainViewArray.n (length self.mainViewArray)) 1)]
        (if (rawequal id (: (. self.mainViewArray (+ index 1)) "getId"))
          (do
            (viewGroup:addView (. self.mainViewArray (+ index 1)))
            (set self.currentMainViewId id))))
      (for [index 0 (- (or self.topViewArray.n (length self.topViewArray)) 1)]
        (viewGroup:addView (. self.topViewArray (+ index 1)))))))
(set ViewSwapper.NULL_VIEW_ARRAY (java_new_array nil 0))
ViewSwapper

