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
;; package org.allbinary.graphics.displayable
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MyCanvas {})
(tset package.loaded "org.allbinary.graphics.displayable.MyCanvas" MyCanvas)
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
(var Canvas (require "javax.microedition.lcdui.Canvas"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var MyCommandInterface (java_lazy "org.allbinary.graphics.displayable.command.MyCommandInterface"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var TouchJ2ME (java_lazy "org.allbinary.input.TouchJ2ME"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var ABStack (java_lazy "org.allbinary.util.ABStack"))
(var DisplayableInterface (require "org.allbinary.graphics.displayable.DisplayableInterface"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set MyCanvas.__index MyCanvas)
(set MyCanvas.className "MyCanvas")
(set MyCanvas.javaClassName "org.allbinary.graphics.displayable.MyCanvas")
(setmetatable MyCanvas {"__index" Canvas})
(set MyCanvas.java_implements " DisplayableInterface MyCommandInterface ")
(do
  (set MyCanvas.java_interfaces (fn []
      [DisplayableInterface MyCommandInterface])))
(fn MyCanvas._init_fields [self]
  (set self.lockObject (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (if (= self.name_f_pMyCanvas nil)
    (do
      (set self.name_f_pMyCanvas nil)))
  (if (= self.childNameList_pMyCanvas nil)
    (do
      (set self.childNameList_pMyCanvas nil)))
  (if (= self.commandStack_pMyCanvas nil)
    (do
      (set self.commandStack_pMyCanvas nil)))
  (set self.commandListener_pMyCanvas NullCommandListener.NULL_COMMAND_LISTENER)
  (if (= self.paused_pMyCanvas nil)
    (do
      (set self.paused_pMyCanvas false)))
  (set self.touchME_pMyCanvas (TouchJ2ME.new)))
(fn MyCanvas._jinit [self name childNameList]
  (java_super_init Canvas self)
  (MyCanvas._init_fields self)
  (self.logUtil:putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR)
  (self.displayInfo:update self self.canvasStrings.CONSTRUCTOR)
  (set self.name_f_pMyCanvas name)
  (set self.childNameList_pMyCanvas childNameList)
  (set self.commandStack_pMyCanvas (: (StdUtil.getInstance) "createStack"))
  self)
(fn MyCanvas.new [...]
  (var self (setmetatable {} MyCanvas))
  (MyCanvas._jinit self ...)
  self)
(fn MyCanvas.getWidth [self]
  ((java_super Canvas "getWidth" 0) self))
(java_overload MyCanvas "getWidth" 0 nil "")
(fn MyCanvas.getHeight [self]
  ((java_super Canvas "getHeight" 0) self))
(java_overload MyCanvas "getHeight" 0 nil "")
(fn MyCanvas.setFullScreenMode [self mode]
  ((java_super Canvas "setFullScreenMode" 1) self mode)
  (self.displayInfo:update self self.canvasStrings.SET_FULL_SCREEN_MODE)
  (values))
(do
  (java_overload MyCanvas "setFullScreenMode" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn MyCanvas.sizeChanged [self w h]
  (self.displayInfo:update self self.canvasStrings.SIZE_CHANGED)
  (values))
(do
  (java_overload MyCanvas "sizeChanged" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.getCommandStack [self]
  self.commandStack_pMyCanvas)
(java_overload MyCanvas "getCommandStack" 0 nil "")
(fn MyCanvas.isCommand [self command]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.commandStack_pMyCanvas:contains command)))
(do
  (java_overload MyCanvas "isCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command")))) "ClassOrInterfaceType:Command"))
(fn MyCanvas.addCommand [self command]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (self.commandStack_pMyCanvas:contains command)))
      (do
        (self.commandStack_pMyCanvas:push command)
        ((java_super Canvas "addCommand" 1) self command)))))
(do
  (java_overload MyCanvas "addCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command")))) "ClassOrInterfaceType:Command"))
(fn MyCanvas.removeCommand [self command]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.commandStack_pMyCanvas:removeElement command)
    ((java_super Canvas "removeCommand" 1) self command)))
(do
  (java_overload MyCanvas "removeCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command")))) "ClassOrInterfaceType:Command"))
(fn MyCanvas.removeAllCommands [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var size (self.commandStack_pMyCanvas:size))
    (for [index 0 (- size 1)]
      ((java_super Canvas "removeCommand" 1) self (self.commandStack_pMyCanvas:pop)))))
(java_overload MyCanvas "removeAllCommands" 0 nil "")
(fn MyCanvas.setCommandListener [self l]
  ((java_super Canvas "setCommandListener" 1) self l)
  (set self.commandListener_pMyCanvas l))
(do
  (java_overload MyCanvas "setCommandListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn MyCanvas.getCustomCommandListener [self]
  self.commandListener_pMyCanvas)
(java_overload MyCanvas "getCustomCommandListener" 0 nil "")
(fn MyCanvas.isPaused [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.paused_pMyCanvas))
(java_overload MyCanvas "isPaused" 0 nil "")
(fn MyCanvas.removePauseCommand [self]
  (self:removeCommand (. (MyCommandsFactory.getInstance) "PAUSE_COMMAND"))
  (values))
(java_overload MyCanvas "removePauseCommand" 0 nil "")
(fn MyCanvas.pause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.logUtil:putF self.commonStrings.START self self.canvasStrings.PAUSE)
    (self:removePauseCommand)
    (self:addCommand (. (MyCommandsFactory.getInstance) "RESUME_COMMAND"))
    (self:setPaused true)))
(java_overload MyCanvas "pause" 0 nil "")
(fn MyCanvas.unPause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.logUtil:putF self.commonStrings.START self self.canvasStrings.UN_PAUSE)
    (self:removeCommand (. (MyCommandsFactory.getInstance) "RESUME_COMMAND"))
    (self:addCommand (. (MyCommandsFactory.getInstance) "PAUSE_COMMAND"))
    (self:setPaused false)))
(java_overload MyCanvas "unPause" 0 nil "")
(fn MyCanvas.process [self]
  (self.displayInfo:process)
  (values))
(java_overload MyCanvas "process" 0 nil "")
(fn MyCanvas.paint [self graphics] nil)
(do
  (java_overload MyCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn MyCanvas.draw [self graphics] nil)
(do
  (java_overload MyCanvas "draw" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn MyCanvas.hasChild [self displayable]
  (self.childNameList_pMyCanvas:contains displayable.name_f_pMyCanvas))
(do
  (java_overload MyCanvas "hasChild" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyCanvas")))) "ClassOrInterfaceType:MyCanvas"))
(fn MyCanvas.destroy [self]
  (self.logUtil:putF "Destroyed MyCanvas" self "destroy")
  (values))
(java_overload MyCanvas "destroy" 0 nil "")
(fn MyCanvas.setPaused [self isPaused]
  (set self.paused_pMyCanvas isPaused))
(do
  (java_overload MyCanvas "setPaused" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn MyCanvas.keyPressedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.keyRepeatedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.keyReleasedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.pointerDragged [self x y]
  (self.touchME_pMyCanvas:pointerDragged x y)
  (values))
(do
  (java_overload MyCanvas "pointerDragged" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.pointerPressed [self x y]
  (self.touchME_pMyCanvas:pointerPressed x y)
  (values))
(do
  (java_overload MyCanvas "pointerPressed" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.pointerReleased [self x y]
  (self.touchME_pMyCanvas:pointerReleased x y)
  (values))
(do
  (java_overload MyCanvas "pointerReleased" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn MyCanvas.nextSong [self nextSongSound leftVolume rightVolume] nil)
(do
  (java_overload MyCanvas "nextSong" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Sound"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Sound,INT:,INT:"))
MyCanvas

