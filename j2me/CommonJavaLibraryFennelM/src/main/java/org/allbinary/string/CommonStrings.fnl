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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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

