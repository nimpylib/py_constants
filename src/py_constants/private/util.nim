
template genPyConstImpl[T](None; reprS: string; val: T){.dirty.} =
  type
    `None Type`* = distinct typeof val

  const
    # Python-like boolean literals

    None* = `None Type`(val) ## Python-like None for special handling

  proc `$`*(_: `None Type`): string = reprS

template genPyConst*(None; reprS: string){.dirty.} =
  bind genPyConstImpl
  genPyConstImpl None, reprS, NaN

template genBoolablePyConst*(None; reprS: string; val: bool){.dirty.} =
  bind genPyConstImpl
  genPyConstImpl None, reprS, val
  converter toBool*(_: `None Type`): bool = val

