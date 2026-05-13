object whisky {
  method rendimientoQueOtorga(dosisConsumida) = 0.9 ** dosisConsumida
}

object terere {
  method rendimientoQueOtorga(dosisConsumida) = 1.max(0.1 * dosisConsumida)
}

object cianuro {
  method rendimientoQueOtorga(dosisConsumida) = 0
}

object licuado {
  const nutrientes = []

  method agregarNutriente(valor) {
    nutrientes.add(valor)
  }

  method rendimientoQueOtorga(dosis) {
    return (nutrientes.sum()) * (dosis / 1000)
  }
}

object aguaSaborizada {
  var bebidaBase = whisky

  method cambiarBebida(bebida) {
    bebidaBase = bebida
  }

  method rendimientoQueOtorga(dosis) {
    return 1 + bebidaBase.rendimientoQueOtorga(dosis * 0.25)
  }
}

object coctel {
  const bebidas = []

  method agregarBebida(bebida) {
    bebidas.add(bebida)
  }

 method rendimientoQueOtorga(dosis) {
  var resultado = 1
  bebidas.forEach({ b => resultado = resultado * b.rendimientoQueOtorga(dosis / bebidas.size())})
  return resultado
}
}