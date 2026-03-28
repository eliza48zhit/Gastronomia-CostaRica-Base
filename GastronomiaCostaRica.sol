// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title GastronomiaCostaRica
 * @dev Registro historico con Likes, Dislikes e Identificador de Maridaje Sugerido.
 */
contract GastronomiaCostaRica {

    struct Plato {
        string nombre;
        string descripcion;
        string maridaje; // Ej: Cafe Chorreado, Fresco de Cas, Agua Dulce
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public menuHistorico;
    uint256 public totalPlatos;

    constructor() {
        // Inauguramos con el Gallo Pinto (con Salsa Lizano)
        registrarPlato(
            "Gallo Pinto", 
            "Arroz y frijoles mezclados con especias y Salsa Lizano, servido con huevo y natilla.",
            "Cafe Chorreado"
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _descripcion, 
        string memory _maridaje
    ) public {
        require(bytes(_nombre).length + bytes(_descripcion).length <= 200, "Texto demasiado largo");
        
        totalPlatos++;
        menuHistorico[totalPlatos] = Plato({
            nombre: _nombre, 
            descripcion: _descripcion,
            maridaje: _maridaje,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalPlatos, "El plato no existe.");
        menuHistorico[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalPlatos, "El plato no existe.");
        menuHistorico[_id].dislikes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre, 
        string memory descripcion, 
        string memory maridaje,
        uint256 likes, 
        uint256 dislikes
    ) {
        require(_id > 0 && _id <= totalPlatos, "ID invalido.");
        Plato storage p = menuHistorico[_id];
        return (p.nombre, p.descripcion, p.maridaje, p.likes, p.dislikes);
    }
}
