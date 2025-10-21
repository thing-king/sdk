import macros

import pkg/jsony_plus
import pkg/jsony_plus/serialized_node_macros
# import pkg/jsony_plus/serialized_node_macros2

import strutils
import sequtils

# importMacro thing, (a, b, c)
proc thingLib(a: cstring; b: cstring; c: cstring): cstring {.importc: "thingFFI", dynlib: "/home/savant/thing/bin/libthing_build.so".}
proc webLib(a: cstring; b: cstring; c: cstring): cstring {.importc: "webFFI", dynlib: "/home/savant/thing/bin/libthing_build.so".}

macro thing*(args: varargs[untyped]): untyped =
  let node = nnkCommand.newTree(ident("thing"))
  for arg in args:
    node.add(arg)
  
  let filePath = args[0].lineInfoObj().filename
  let parts = filePath.split("/")
  let fileName = parts[parts.len - 1].split(".")[0]

  let filePathNode = newStrLitNode(filePath)
  let fileNameNode = newStrLitNode(fileName)
  let a = toSerializedNode(node).toJson().cstring
  let b = toSerializedNode(filePathNode).toJson().cstring
  let c = toSerializedNode(fileNameNode).toJson().cstring
  return toNimNode(parse[SerializedNode]($thingLib(a, b, c)))
macro web*(args: varargs[untyped]): untyped =
  proc leftMost(node: NimNode): NimNode =
    if node.len == 0:
      return node
    elif node.kind == nnkInfix:
      return leftMost(node[1])  # For infix, go to left operand
    else:
      return leftMost(node[0])
  
  if args.len > 2:
    error "web macro takes at most 2 arguments"

  let node = args[0]
  let leftMostThingNode = node.leftMost
  try:
    if leftMostThingNode.strVal != "thing":
      error "web macro must be `web thing ...`, currently: " & leftMostThingNode.strVal, leftMostThingNode
  except:
    error "2 web macro must be `web thing ...`", leftMostThingNode
  
  if args.len == 2:
    if args[1].kind != nnkStmtList:
      error "expected a block as last argument", args[1]
    
    node.add args[1]


  let filePath = args[0].lineInfoObj().filename
  let parts = filePath.split("/")
  let fileName = parts[parts.len - 1].split(".")[0]

  let filePathNode = newStrLitNode(filePath)
  let fileNameNode = newStrLitNode(fileName)
  let a = toSerializedNode(node).toJson().cstring
  let b = toSerializedNode(filePathNode).toJson().cstring
  let c = toSerializedNode(fileNameNode).toJson().cstring
  return toNimNode(parse[SerializedNode]($webLib(a, b, c)))