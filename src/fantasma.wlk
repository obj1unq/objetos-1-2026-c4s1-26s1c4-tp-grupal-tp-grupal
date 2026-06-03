import pakman.*
class Fantasma{
    var property position
    method image() = "fantasmita-rojo-pacman3.png"
    
    method avanzar() {
        const siguiente = persecucion.elCaminoMasCorto(position)
        position = siguiente
    }

    
}
object derecha {
    method siguiente(position) {
        return position.right(1)
        
    }
}
object persecucion{
    method elCaminoMasCorto(posicion)
}

object distanciaEuclidiana{
    var property posP = pakman
    method calcularDistancia(xF, yF){
        const xP = pakman.position().x()
        const yP = pakman.position().y()

        return ((xF*2 - xP*2) + (yF*2 - yP*2))
    }
}

// Este es gravedad de pepita game, lo voy a utilizar para agregar los fantasmas a un set y se muevan al mismo tiempo
object busqueda {
    const property perseguidores = #{} //podría solo trabajar con un fantasmin, pero dejo preparado para que otras cosas puedan aparecer, quizas los zombies?

    method agregar(perseguidor) {
        perseguidores.add(perseguidor)
    }

    method eliminar(perseguidor) {
        perseguidores.remove(perseguidor)
    }

    method comenzar() {
        game.onTick(800, "GRAVEDAD", {perseguidores.forEach({perseguidor => perseguidor.avanzar()})})
    }

    method detener() {
        game.removeTickEvent("busqueda")
    }
}