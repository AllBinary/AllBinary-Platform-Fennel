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
;; package org.allbinary.string
(var CommonStrings {})
(tset package.loaded "org.allbinary.string.CommonStrings" CommonStrings)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set CommonStrings.__index CommonStrings)
(set CommonStrings.className "CommonStrings")
(set CommonStrings.javaClassName "org.allbinary.string.CommonStrings")
(fn CommonStrings._init_fields [self]
  (set self.EMPTY "Empty")
  (set self.CREATE_IMAGE "createImage")
  (set self.PLEASE_WAIT "Please Wait")
  (set self.PLEASE_WAIT_FOR_SERVER "Please Wait Getting Data From Server...")
  (set self.PERIODS "...")
  (set self.LOADING "Loading...")
  (set self.CONSTRUCTOR "Constructor")
  (set self.START "Start")
  (set self.END "End")
  (set self.EXCEPTION "Exception")
  (set self.EXCEPTION_LABEL "Exception: ")
  (set self.CLEANUP "cleanup")
  (set self.INIT "init")
  (set self.CLOSE "close")
  (set self.UP "up")
  (set self.DOWN "down")
  (set self.LEFT "left")
  (set self.RIGHT "right")
  (set self.DIRECTION_NAME [self.DOWN self.LEFT self.RIGHT self.UP])
  (set self.CREATE "Create")
  (set self.REMOVE "Remove")
  (set self.UPDATE "Update")
  (set self.DELETE "Delete")
  (set self.delete "delete")
  (set self.LOAD "load")
  (set self.SAVE "save")
  (set self.ADD "Add")
  (set self.DROP "Drop")
  (set self.INSERT "Insert")
  (set self.VISIT "visit")
  (set self.START_METHOD_NAME self.START)
  (set self.END_METHOD_NAME "end")
  (set self.GET "get")
  (set self.PROCESS "process")
  (set self.GET_INSTANCE "getInstance")
  (set self.GET_LIST "getList")
  (set self.RUN "run")
  (set self.START_RUNNABLE "Start Runnable")
  (set self.RUNNING "Running")
  (set self.END_RUNNABLE "End Runnable")
  (set self.DISABLE "disable")
  (set self.ENABLE "enable")
  (set self.SUCCESS "Command Success")
  (set self.FAILURE "Command Failed")
  (set self.NOT_IMPLEMENTED "Not Implemented")
  (set self.UNKNOWN "Unknown")
  (set self.ON_EVENT "onEvent")
  (set self.IS_VALID "isValid")
  (set self.TOSTRING "toString")
  (set self.ADD_LISTENER "addListener")
  (set self.REMOVE_LISTENER "removeListener")
  (set self.SIZE "size"))
(fn CommonStrings._jinit [self]
  (CommonStrings._init_fields self)
  self)
(fn CommonStrings.new []
  (CommonStrings._jinit (setmetatable {} CommonStrings)))
(fn CommonStrings.getInstance []
  CommonStrings.instance_f)
(set CommonStrings.instance_f (CommonStrings.new))
CommonStrings

