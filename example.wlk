class Criatura {
    var poderMagico
    const astucia
    var rol
    method poderOfensivo() {
      return poderMagico + rol.extraPoder()
    }
    method esFormidable()
    method esAstuta()
    method esExtraordinaria() {
      return rol.esExtraordinario(self)
    }
    method cambiarDeRol() {
      if(rol.puedeCambiarDeRol()){
        rol = rol.cambioDeRol()
      }
    }
    method fallarConquista() {
      poderMagico = poderMagico - (poderMagico * 0.15)
    }
}

class Hada inherits Criatura {
    var velocidad = 2
    override method esAstuta() {
      return astucia > 50
    }
    override method esExtraordinaria() {
      return super() && velocidad > 10
    }
    method aumentarVelocidad(unaCant) {
      velocidad = (velocidad + unaCant).min(25)
    }
}

class Duende inherits Criatura {
    override method poderOfensivo() {
      return super() * 1.1
    }
    override method esAstuta() {
      return false
    }
}

class Rol {
    method extraPoder()
    method esExtraordinario(unaCriatura)
    method puedeCambiarDeRol(unaMascota)
    method cambioDeRol()
}

class Guardian inherits Rol {
    override method extraPoder() {
      return 100
    }
    override method esExtraordinario(unaCriatura) {
      return unaCriatura.getPoderMagico() > 50
    }
    override method puedeCambiarDeRol(unaMascota) {
      return (!unaMascota.tieneCuernos() && unaMascota.getEdad() == 1) 
    }
    override method cambioDeRol() {
      return Domador
    }
}

class Hechicero inherits Rol {
    override method extraPoder() {
      return 0
    }
    override method esExtraordinario(unaCriatura) {
      return true
    }
    override method puedeCambiarDeRol(unaMascota) {
      return true
    }
    override method cambioDeRol() {
      return Guardian
    }
}

class Domador inherits Rol {
    const mascotas = #{}
    override method extraPoder() {
      return mascotas.filter({m => m.tieneCuernos()}).size() * 150
    }
    override method esExtraordinario(unaCriatura) {
      return mascotas.all({m => m.esVeterano()})
    }
    override method puedeCambiarDeRol(unaMascota) {
      return unaMascota.esMagica() && unaMascota.tieneCuernos()
    }
}

class Mascota {
    const edad
    const tieneCuernos
    const esMagica
    method tieneCuernos() {
      return tieneCuernos
    }
    method esVeterano() {
      return edad >= 10
    }
    method esMagica() {
      return esMagica
    }
}