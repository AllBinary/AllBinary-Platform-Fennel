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
;; package org.allbinary.graphics.j2me.workarea
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WorkAreaJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel" WorkAreaJPanel)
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
(var Component (java_lazy "java.awt.Component"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridBagLayout (java_lazy "java.awt.GridBagLayout"))
(var EventListener (java_lazy "java.util.EventListener"))
(var HashMap (java_lazy "java.util.HashMap"))
(var LinkedList (java_lazy "java.util.LinkedList"))
(var swing (java_lazy "javax.swing"))
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var StatusFactory (java_lazy "org.allbinary.graphics.j2me.StatusFactory"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var CanvasJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventListener (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener"))
(var MyCanvasEventService (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService"))
(var PropertiesJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel"))
(var ToolJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel"))
(var LOGGING (java_lazy "org.allbinary.log.LOGGING"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var GridBagConstraints (java_lazy "java.awt.GridBagConstraints"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var KeyAdapter (java_lazy "java.awt.event.KeyAdapter"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var WorkAreaJPanelInterface (require "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface"))
(var Runnable (require "java.lang.Runnable"))
(var WorkAreaDom (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaDom"))
(var WorkAreaJTreeJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set WorkAreaJPanel.__index WorkAreaJPanel)
(set WorkAreaJPanel.className "WorkAreaJPanel")
(set WorkAreaJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel")
(setmetatable WorkAreaJPanel {"__index" JPanel})
(set WorkAreaJPanel.java_implements " WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable ")
(do
  (set WorkAreaJPanel.java_interfaces (fn []
      [WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable])))
(fn WorkAreaJPanel._init_fields [self]
  (set self.lockObject_pWorkAreaJPanel (java_new_array nil 0))
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.canvasJPanelList_pWorkAreaJPanel nil)
    (do
      (set self.canvasJPanelList_pWorkAreaJPanel nil)))
  (if (= self.canvasHolderJPanel_pWorkAreaJPanel nil)
    (do
      (set self.canvasHolderJPanel_pWorkAreaJPanel nil)))
  (if (= self.name_f_pWorkAreaJPanel nil)
    (do
      (set self.name_f_pWorkAreaJPanel nil)))
  (if (= self.selectedFrame_pWorkAreaJPanel nil)
    (do
      (set self.selectedFrame_pWorkAreaJPanel 0)))
  (if (= self.propertiesJPanel_pWorkAreaJPanel nil)
    (do
      (set self.propertiesJPanel_pWorkAreaJPanel nil)))
  (if (= self.workAreaJTreeJPanel_pWorkAreaJPanel nil)
    (do
      (set self.workAreaJTreeJPanel_pWorkAreaJPanel nil)))
  (set self.isPlaying_f_pWorkAreaJPanel false)
  (if (= self.innerJPanel_pWorkAreaJPanel nil)
    (do
      (set self.innerJPanel_pWorkAreaJPanel nil))))
(fn WorkAreaJPanel._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (WorkAreaJPanel._new4 self ...)) (= count 2)
    (do
      (WorkAreaJPanel._new2 self ...))
    (do
      (error (.. "No constructor of WorkAreaJPanel takes " (.. count " arguments")))
      (values))))
(fn WorkAreaJPanel.new [...]
  (var self (setmetatable {} WorkAreaJPanel))
  (WorkAreaJPanel._jinit self ...)
  self)
(fn WorkAreaJPanel._new4 [self name dimension x y]
  (java_super_init JPanel self)
  (WorkAreaJPanel._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:initComponents)
      (set self.name_f_pWorkAreaJPanel name)
      (self:initMyComponents dimension)
      (set self.workAreaJTreeJPanel_pWorkAreaJPanel (WorkAreaJTreeJPanel.new self.name_f_pWorkAreaJPanel))
      (var canvasJPanel (CanvasJPanel.new self.workAreaJTreeJPanel_pWorkAreaJPanel (self:getSize) x y))
      (self.canvasJPanelList_pWorkAreaJPanel:add canvasJPanel)
      (set self.selectedFrame_pWorkAreaJPanel 0)
      (: self.propertiesJPanel_pWorkAreaJPanel "set" self.workAreaJTreeJPanel_pWorkAreaJPanel)
      (self.canvasHolderJPanel_pWorkAreaJPanel:add canvasJPanel)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn WorkAreaJPanel._new2 [self workAreaDom dimension]
  (java_super_init JPanel self)
  (WorkAreaJPanel._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:initComponents)
      (set self.name_f_pWorkAreaJPanel (workAreaDom:getName))
      (self:initMyComponents dimension)
      (var canvasNodeList (workAreaDom:getCanvasNodes))
      (var numberOfFrames (canvasNodeList:size))
      (for [index 0 (- numberOfFrames 1)]
        (var node (canvasNodeList:get index))
        (var canvasJPanel (CanvasJPanel.new self.workAreaJTreeJPanel_pWorkAreaJPanel (self:getSize) (CanvasDom.new node)))
        (self.canvasJPanelList_pWorkAreaJPanel:add canvasJPanel))
      (set self.selectedFrame_pWorkAreaJPanel 0)
      (self.canvasHolderJPanel_pWorkAreaJPanel:add (self:getCurrentFrame))
      (: self.propertiesJPanel_pWorkAreaJPanel "set" self.workAreaJTreeJPanel_pWorkAreaJPanel)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.LOADINGERROR)
            (do
              (self.logUtil:put "Constructor Error" self "WorkAreaJPanel" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn WorkAreaJPanel.initMyComponents [self dimension]
  (set self.workAreaJTreeJPanel_pWorkAreaJPanel (WorkAreaJTreeJPanel.new self.name_f_pWorkAreaJPanel))
  (set self.canvasHolderJPanel_pWorkAreaJPanel (JPanel.new))
  (self.canvasHolderJPanel_pWorkAreaJPanel:setSize dimension)
  (self.canvasHolderJPanel_pWorkAreaJPanel:setLayout (GridLayout.new 1 1))
  (self:setSize dimension)
  (set self.canvasJPanelList_pWorkAreaJPanel (LinkedList.new))
  (var gridBagLayout (GridBagLayout.new))
  (var gridBagConstraints (GridBagConstraints.new))
  (self.innerJPanel_pWorkAreaJPanel:setLayout gridBagLayout)
  (set gridBagConstraints.gridx 0)
  (set gridBagConstraints.gridy 0)
  (set gridBagConstraints.gridwidth 1)
  (set gridBagConstraints.fill GridBagConstraints.BOTH)
  (set gridBagConstraints.weightx 0.05)
  (set gridBagConstraints.weighty 0.05)
  (var toolJPanel (ToolJPanel.new))
  (gridBagLayout:setConstraints toolJPanel gridBagConstraints)
  (self.innerJPanel_pWorkAreaJPanel:add toolJPanel)
  (set gridBagConstraints (GridBagConstraints.new))
  (set gridBagConstraints.gridx 1)
  (set gridBagConstraints.gridy 0)
  (set gridBagConstraints.gridwidth 6)
  (set gridBagConstraints.fill GridBagConstraints.BOTH)
  (set gridBagConstraints.weightx 1)
  (set gridBagConstraints.weighty 1)
  (gridBagLayout:setConstraints self.canvasHolderJPanel_pWorkAreaJPanel gridBagConstraints)
  (self.innerJPanel_pWorkAreaJPanel:add self.canvasHolderJPanel_pWorkAreaJPanel)
  (set gridBagConstraints (GridBagConstraints.new))
  (set gridBagConstraints.gridx 8)
  (set gridBagConstraints.gridy 0)
  (set gridBagConstraints.gridwidth GridBagConstraints.REMAINDER)
  (set gridBagConstraints.fill GridBagConstraints.BOTH)
  (set gridBagConstraints.weightx 0.1)
  (set gridBagConstraints.weighty 0.1)
  (set self.propertiesJPanel_pWorkAreaJPanel (PropertiesJPanel.new))
  (gridBagLayout:setConstraints self.propertiesJPanel_pWorkAreaJPanel gridBagConstraints)
  (self.innerJPanel_pWorkAreaJPanel:add self.propertiesJPanel_pWorkAreaJPanel)
  (MyCanvasEventService.addListener self)
  (values))
(do
  (java_overload WorkAreaJPanel "initMyComponents" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Dimension")))) "ClassOrInterfaceType:Dimension"))
(fn WorkAreaJPanel.getCanvasHashMap [self]
  (var canvasJPanelHashMap (: (StdUtil.getInstance) "createHashMap"))
  (var size (self.canvasJPanelList_pWorkAreaJPanel:size))
  (for [index 0 (- size 1)]
    (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get index))
    (canvasJPanelHashMap:put (canvasJPanel:getTreeNode) index))
  canvasJPanelHashMap)
(java_overload WorkAreaJPanel "getCanvasHashMap" 0 nil "")
(fn WorkAreaJPanel.play [self]
  (do
    (if (= self.lockObject_pWorkAreaJPanel nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.isPlaying_f_pWorkAreaJPanel true)))
(java_overload WorkAreaJPanel "play" 0 nil "")
(fn WorkAreaJPanel.stop [self]
  (do
    (if (= self.lockObject_pWorkAreaJPanel nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.isPlaying_f_pWorkAreaJPanel false)))
(java_overload WorkAreaJPanel "stop" 0 nil "")
(fn WorkAreaJPanel.isPlaying [self]
  (do
    (if (= self.lockObject_pWorkAreaJPanel nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.isPlaying_f_pWorkAreaJPanel))
(java_overload WorkAreaJPanel "isPlaying" 0 nil "")
(fn WorkAreaJPanel.getName [self]
  self.name_f_pWorkAreaJPanel)
(java_overload WorkAreaJPanel "getName" 0 nil "")
(fn WorkAreaJPanel.setName [self value]
  (set self.name_f_pWorkAreaJPanel value))
(do
  (java_overload WorkAreaJPanel "setName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn WorkAreaJPanel.disableCanvas [self]
  (self.canvasHolderJPanel_pWorkAreaJPanel:removeAll)
  (values))
(java_overload WorkAreaJPanel "disableCanvas" 0 nil "")
(fn WorkAreaJPanel.enableCanvas [self]
  (self.canvasHolderJPanel_pWorkAreaJPanel:add (self:getCurrentFrame))
  (values))
(java_overload WorkAreaJPanel "enableCanvas" 0 nil "")
(fn WorkAreaJPanel.deselect [self]
  ((java_super JPanel "setVisible" 1) self false)
  (values))
(java_overload WorkAreaJPanel "deselect" 0 nil "")
(fn WorkAreaJPanel.select_j0 [self]
  ((java_super JPanel "setVisible" 1) self true)
  (if (rawequal (self.canvasHolderJPanel_pWorkAreaJPanel:getComponentCount) 1)
    (do
      (var component (self.canvasHolderJPanel_pWorkAreaJPanel:getComponent 0))
      (if (not (rawequal component nil))
        (do
          (component:repaint))))))
(fn WorkAreaJPanel.changeZoom [self factor]
  (var size (self.canvasJPanelList_pWorkAreaJPanel:size))
  (for [index 0 (- size 1)]
    (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get index))
    (: (canvasJPanel:getGrid) "setZoom" (- (band (+ (+ (: (canvasJPanel:getGrid) "getZoom") factor) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(do
  (java_overload WorkAreaJPanel "changeZoom" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn WorkAreaJPanel.getCurrentFrame [self]
  (self.canvasJPanelList_pWorkAreaJPanel:get self.selectedFrame_pWorkAreaJPanel))
(java_overload WorkAreaJPanel "getCurrentFrame" 0 nil "")
(fn WorkAreaJPanel.initDuplicate [self newCanvasJPanel]
  (if (not (rawequal newCanvasJPanel nil))
    (do
      (self.canvasJPanelList_pWorkAreaJPanel:add newCanvasJPanel)
      (self:select (- (self.canvasJPanelList_pWorkAreaJPanel:size) 1)))))
(do
  (java_overload WorkAreaJPanel "initDuplicate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CanvasJPanel")))) "ClassOrInterfaceType:CanvasJPanel"))
(fn WorkAreaJPanel.duplicate_j1_1 [self treeNode]
  (var canvasJPanelHashMap (self:getCanvasHashMap))
  (if (canvasJPanelHashMap:containsKey treeNode)
    (do
      (var frameInteger (canvasJPanelHashMap:get treeNode))
      (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get ((. (require "allbinary_java") "number_value") frameInteger "intValue")))
      (self:initDuplicate (canvasJPanel:duplicate)))))
(fn WorkAreaJPanel.autoRotate [self increments totalAngle]
  (var incrementAngle (pick-values 1 (java_idiv totalAngle increments)))
  (for [index 1 (- increments 1)]
    (var canvasJPanel (self:getCurrentFrame))
    (var newCanvasJPanel (canvasJPanel:duplicate))
    (newCanvasJPanel:setAngle (- (band (+ (* incrementAngle index) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (self:initDuplicate newCanvasJPanel)))
(do
  (java_overload WorkAreaJPanel "autoRotate" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn WorkAreaJPanel.explodeAll [self]
  (var canvasJPanel (self:getCurrentFrame))
  (canvasJPanel:explodeAll)
  (values))
(java_overload WorkAreaJPanel "explodeAll" 0 nil "")
(fn WorkAreaJPanel.autoExplode_j2 [self numberOfFrames explodeType]
  (for [index 1 (- numberOfFrames 1)]
    (var canvasJPanel (self:getCurrentFrame))
    (var newCanvasJPanel (canvasJPanel:duplicate))
    (newCanvasJPanel:explode (+ index 1) explodeType)
    (self:initDuplicate newCanvasJPanel)))
(fn WorkAreaJPanel.autoMirror [self]
  (var canvasJPanel (self:getCurrentFrame))
  (var newCanvasJPanel (canvasJPanel:duplicate))
  (newCanvasJPanel:mirror)
  (self:initDuplicate newCanvasJPanel)
  (values))
(java_overload WorkAreaJPanel "autoMirror" 0 nil "")
(fn WorkAreaJPanel.select_j1_1 [self index]
  (do
    (if (= self.lockObject_pWorkAreaJPanel nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (< index (self.canvasJPanelList_pWorkAreaJPanel:size))
      (do
        (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get index))
        (if (not (rawequal canvasJPanel nil))
          (do
            (self.canvasHolderJPanel_pWorkAreaJPanel:removeAll)
            (self.canvasHolderJPanel_pWorkAreaJPanel:add canvasJPanel)
            (set self.selectedFrame_pWorkAreaJPanel index)
            (canvasJPanel:changed)
            (self.canvasHolderJPanel_pWorkAreaJPanel:repaint)
            (canvasJPanel:repaint)))))))
(fn WorkAreaJPanel.select_j1_2 [self treeNode]
  (var canvasJPanelHashMap (self:getCanvasHashMap))
  (var frameInteger (canvasJPanelHashMap:get treeNode))
  (if (not (rawequal frameInteger nil))
    (do
      (self:select ((. (require "allbinary_java") "number_value") frameInteger "intValue")))))
(fn WorkAreaJPanel.getDocument []
  WorkAreaJPanel.document)
(fn WorkAreaJPanel.toDocument [self]
  (set WorkAreaJPanel.document (: (DomHelper.getInstance) "createDocument"))
  (var workAreaNode (WorkAreaJPanel.document:createElement WorkAreaDom.WORKAREA))
  (var nameNode (WorkAreaJPanel.document:createElement WorkAreaDom.NAME))
  (var nameTextNode (WorkAreaJPanel.document:createTextNode self.name_f_pWorkAreaJPanel))
  (nameNode:appendChild nameTextNode)
  (var framesNode (WorkAreaJPanel.document:createElement WorkAreaDom.FRAMES))
  (var size (self.canvasJPanelList_pWorkAreaJPanel:size))
  (for [index 0 (- size 1)]
    (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get index))
    (framesNode:appendChild (canvasJPanel:toDom)))
  (workAreaNode:appendChild nameNode)
  (workAreaNode:appendChild framesNode)
  (WorkAreaJPanel.document:appendChild workAreaNode)
  WorkAreaJPanel.document)
(java_overload WorkAreaJPanel "toDocument" 0 nil "")
(fn WorkAreaJPanel.initComponents [self]
  (set self.innerJPanel_pWorkAreaJPanel (JPanel.new))
  (self:setLayout (GridLayout.new 1 1))
  (self.innerJPanel_pWorkAreaJPanel:addKeyListener ((fn []
      (var java_outer_self self)
      (var o (or (and KeyAdapter.new (KeyAdapter.new)) (setmetatable {} {"__index" KeyAdapter})))
      (fn o.keyTyped [self evt]
        (: (or (and self.innerJPanelKeyTyped self) java_outer_self) "innerJPanelKeyTyped" evt)
        (values))
      (java_overload o "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent")
      (fn o.keyPressed [self evt]
        (: (or (and self.innerJPanelKeyPressed self) java_outer_self) "innerJPanelKeyPressed" evt)
        (values))
      (java_overload o "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent")
      (fn o.keyReleased [self evt]
        (: (or (and self.innerJPanelKeyReleased self) java_outer_self) "innerJPanelKeyReleased" evt)
        (values))
      (java_overload o "keyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent")
      o)))
  (self:add self.innerJPanel_pWorkAreaJPanel)
  (values))
(java_overload WorkAreaJPanel "initComponents" 0 nil "")
(fn WorkAreaJPanel.innerJPanelKeyReleased [self evt]
  (: (StatusFactory.getInstance) "setStatus" "Key Pressed1")
  (values))
(do
  (java_overload WorkAreaJPanel "innerJPanelKeyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.innerJPanelKeyPressed [self evt]
  (: (StatusFactory.getInstance) "setStatus" "Key Pressed2")
  (values))
(do
  (java_overload WorkAreaJPanel "innerJPanelKeyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.innerJPanelKeyTyped [self evt]
  (: (StatusFactory.getInstance) "setStatus" "Key Pressed3")
  (values))
(do
  (java_overload WorkAreaJPanel "innerJPanelKeyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.keyPressed [self keyEvent]
  (: (self:getCurrentFrame) "keyPressed" keyEvent)
  (values))
(do
  (java_overload WorkAreaJPanel "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.keyReleased [self keyEvent] nil)
(do
  (java_overload WorkAreaJPanel "keyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.keyTyped [self keyEvent] nil)
(do
  (java_overload WorkAreaJPanel "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn WorkAreaJPanel.delete [self evt]
  (var canvasJPanelHashMap (self:getCanvasHashMap))
  (if (canvasJPanelHashMap:containsKey (evt:getTreeNode))
    (do
      (self.canvasHolderJPanel_pWorkAreaJPanel:removeAll)
      (var frameInt (canvasJPanelHashMap:get (evt:getTreeNode)))
      (self.canvasJPanelList_pWorkAreaJPanel:remove ((. (require "allbinary_java") "number_value") frameInt "intValue"))
      (self:select ((. (require "allbinary_java") "number_value") frameInt "intValue")))))
(do
  (java_overload WorkAreaJPanel "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyCanvasEvent")))) "ClassOrInterfaceType:MyCanvasEvent"))
(fn WorkAreaJPanel.duplicate_j1_2 [self evt]
  (self:duplicate (evt:getTreeNode))
  (values))
(fn WorkAreaJPanel.duplicate [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:duplicate_j1 ...))
    (do
      (var parent (. (getmetatable WorkAreaJPanel) "__index"))
      (if parent.duplicate
        (do
          (parent.duplicate self ...))
        (do
          (error (.. "No method duplicate takes " (.. count " arguments")))
          (values))))))
(set WorkAreaJPanel.duplicate__jdispatcher WorkAreaJPanel.duplicate)
(fn WorkAreaJPanel.duplicate_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "MutableTreeNode")))
    (do
      (WorkAreaJPanel.duplicate_j1_1 self ...))
    (do
      (WorkAreaJPanel.duplicate_j1_2 self ...))))
(fn WorkAreaJPanel.select_j1_3 [self evt]
  (self:select (evt:getTreeNode))
  (: (StatusFactory.getInstance) "setStatus" "Frame Selected")
  (values))
(fn WorkAreaJPanel.select [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:select_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:select_j1 ...))
        (do
          (var parent (. (getmetatable WorkAreaJPanel) "__index"))
          (if parent.select
            (do
              (parent.select self ...))
            (do
              (error (.. "No method select takes " (.. count " arguments")))
              (values))))))))
(set WorkAreaJPanel.select__jdispatcher WorkAreaJPanel.select)
(fn WorkAreaJPanel.select_j1 [self ...]
  (var java_a1 ...)
  (if (and true (= (math.type java_a1) "integer"))
    (do
      (WorkAreaJPanel.select_j1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "MutableTreeNode")))
        (do
          (WorkAreaJPanel.select_j1_2 self ...))
        (do
          (WorkAreaJPanel.select_j1_3 self ...))))))
(fn WorkAreaJPanel.rotate [self evt]
  (var canvasJPanelHashMap (self:getCanvasHashMap))
  (var treeNode (evt:getTreeNode))
  (var frameInt (canvasJPanelHashMap:get (evt:getTreeNode)))
  (var canvasJPanel (self.canvasJPanelList_pWorkAreaJPanel:get ((. (require "allbinary_java") "number_value") frameInt "intValue")))
  (if (not (rawequal canvasJPanel nil))
    (do
      (canvasJPanel:addAngle (evt:getAngle))
      (self:select ((. (require "allbinary_java") "number_value") frameInt "intValue"))))
  (: (StatusFactory.getInstance) "setStatus" "Canvas Rotated")
  (values))
(do
  (java_overload WorkAreaJPanel "rotate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyCanvasEvent")))) "ClassOrInterfaceType:MyCanvasEvent"))
(fn WorkAreaJPanel.explode [self evt]
  (self:explodeAll)
  (values))
(do
  (java_overload WorkAreaJPanel "explode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyCanvasEvent")))) "ClassOrInterfaceType:MyCanvasEvent"))
(fn WorkAreaJPanel.autoExplode_j1 [self evt]
  (self:autoExplode 10 0)
  (values))
(fn WorkAreaJPanel.autoExplode [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:autoExplode_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:autoExplode_j1 ...))
        (do
          (var parent (. (getmetatable WorkAreaJPanel) "__index"))
          (if parent.autoExplode
            (do
              (parent.autoExplode self ...))
            (do
              (error (.. "No method autoExplode takes " (.. count " arguments")))
              (values))))))))
(set WorkAreaJPanel.autoExplode__jdispatcher WorkAreaJPanel.autoExplode)
(fn WorkAreaJPanel.center_j0 [self]
  (var canvasJPanel (self:getCurrentFrame))
  (canvasJPanel:center)
  (values))
(fn WorkAreaJPanel.center_j1 [self evt]
  (self:center)
  (values))
(fn WorkAreaJPanel.center [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:center_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:center_j1 ...))
        (do
          (var parent (. (getmetatable WorkAreaJPanel) "__index"))
          (if parent.center
            (do
              (parent.center self ...))
            (do
              (error (.. "No method center takes " (.. count " arguments")))
              (values))))))))
(set WorkAreaJPanel.center__jdispatcher WorkAreaJPanel.center)
(fn WorkAreaJPanel.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (while true
        (if (self:isPlaying)
          (do
            (var size (self.canvasJPanelList_pWorkAreaJPanel:size))
            (var jf_brk_133 false)
            (for [index 0 (- size 1) &until jf_brk_133]
              (if (not (pick-values 1 (self:isPlaying)))
                (do
                  (set jf_brk_133 true)))
              (when (not jf_brk_133)
                (self:select index)
                ((. (require "java.lang.Thread") "sleep") 100))))
          (do
            ((. (require "java.lang.Thread") "sleep") 500)))
        ((. (require "java.lang.Thread") "sleep") 250)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload WorkAreaJPanel "run" 0 nil "")
(set WorkAreaJPanel.document nil)
WorkAreaJPanel

