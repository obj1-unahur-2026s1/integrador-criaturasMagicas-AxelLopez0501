import criaturas.*
class Colonia {
    var area
    const criaturas = #{}
    method atacar(unaColonia) {
        if(self.poderOfensivo() > unaColonia.poderDefensivo()) {
            area = unaColonia.getArea()
        }
        else {
            criaturas.forEach({c => c.fallarConquista()})
        }
    }
    method poderOfensivo() {
        return criaturas.sum({c => c.poderOfensivo()})
    }
    method poderDefensivo() {
        return area.poderOfensivo(self)
    }
    method getArea() {
        return area
    }
}