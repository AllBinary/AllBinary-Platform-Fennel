;; Generated Code Do Not Modify
;; package org.allbinary.android
(var ViewSwapper {})
(tset package.loaded "org.allbinary.android.ViewSwapper" ViewSwapper)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set ViewSwapper.__index ViewSwapper)
(set ViewSwapper.className "ViewSwapper")
(set ViewSwapper.javaClassName "org.allbinary.android.ViewSwapper")
(fn ViewSwapper._init_fields [self]
  (if (= self.rootViewId_pViewSwapper nil)
    (do
      (set self.rootViewId_pViewSwapper 0)))
  (if (= self.activity_pViewSwapper nil)
    (do
      (set self.activity_pViewSwapper nil)))
  (set self.currentMainViewId_pViewSwapper (- 1))
  (set self.mainViewArray_pViewSwapper ViewSwapper.NULL_VIEW_ARRAY)
  (set self.topViewArray_pViewSwapper ViewSwapper.NULL_VIEW_ARRAY))
(fn ViewSwapper._jinit [self activity rootViewId]
  (ViewSwapper._init_fields self)
  (set self.activity_pViewSwapper activity)
  (set self.rootViewId_pViewSwapper rootViewId)
  self)
(fn ViewSwapper.new [...]
  (var self (setmetatable {} ViewSwapper))
  (ViewSwapper._jinit self ...)
  self)
(fn ViewSwapper.setMainViews [self viewArray]
  (set self.mainViewArray_pViewSwapper viewArray))
(fn ViewSwapper.setTopViewArray [self topViewArray]
  (set self.topViewArray_pViewSwapper topViewArray))
(fn ViewSwapper.setMainView [self id]
  (var viewGroup (self.activity_pViewSwapper:findViewById self.rootViewId_pViewSwapper))
  (if (not (rawequal id self.currentMainViewId_pViewSwapper))
    (do
      (for [index 0 (- (or self.topViewArray_pViewSwapper.n (length self.topViewArray_pViewSwapper)) 1)]
        (viewGroup:removeView (. self.topViewArray_pViewSwapper (+ index 1))))
      (for [index 0 (- (or self.mainViewArray_pViewSwapper.n (length self.mainViewArray_pViewSwapper)) 1)]
        (if (not (rawequal id (: (. self.mainViewArray_pViewSwapper (+ index 1)) "getId")))
          (do
            (viewGroup:removeView (. self.mainViewArray_pViewSwapper (+ index 1))))))
      (for [index 0 (- (or self.mainViewArray_pViewSwapper.n (length self.mainViewArray_pViewSwapper)) 1)]
        (if (rawequal id (: (. self.mainViewArray_pViewSwapper (+ index 1)) "getId"))
          (do
            (viewGroup:addView (. self.mainViewArray_pViewSwapper (+ index 1)))
            (set self.currentMainViewId_pViewSwapper id))))
      (for [index 0 (- (or self.topViewArray_pViewSwapper.n (length self.topViewArray_pViewSwapper)) 1)]
        (viewGroup:addView (. self.topViewArray_pViewSwapper (+ index 1)))))))
(set ViewSwapper.NULL_VIEW_ARRAY (java_new_array nil 0))
ViewSwapper

