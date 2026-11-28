// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract Contrato {

    uint256 private valor; 

    event ValorCambiado(uint256 valorAnterior, uint256 valorNuevo);

    function setValor(uint256 _nuevoValor) public {
        uint256 anterior = valor;
        valor = _nuevoValor;
        emit ValorCambiado(anterior, _nuevoValor);
    }

    function getValor() public view returns (uint256) { 
        return valor;
    }

}