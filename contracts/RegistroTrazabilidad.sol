// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract RegistroTrazabilidadCafe {

    enum Estado {
        COSECHADO,
        ACOPIADO,
        PROCESADO,
        CERTIFICADO,
        EXPORTADO,
        IMPORTADO,
        COMERCIALIZADO
    }

    struct LoteCafe {

        bytes32 loteHash;

        string codigoLote;

        string productor;

        string finca;

        string ubicacion;

        uint256 fechaRegistro;

        Estado estadoActual;

        bytes32 certificadoHash;

        bytes32 qrHash;

        bool existe;
    }

    mapping(bytes32 => LoteCafe) private lotes;

    uint256 public totalLotes;

    event LoteRegistrado(
        bytes32 loteHash,
        string codigoLote,
        string productor
    );

    event EstadoActualizado(
        bytes32 loteHash,
        Estado nuevoEstado
    );

    event CertificacionRegistrada(
        bytes32 loteHash,
        bytes32 certificadoHash
    );

    event QRRegistrado(
        bytes32 loteHash,
        bytes32 qrHash
    );

    function registrarLote(
        bytes32 _loteHash,
        string memory _codigoLote,
        string memory _productor,
        string memory _finca,
        string memory _ubicacion
    ) public {

        require(
            !lotes[_loteHash].existe,
            "El lote ya existe"
        );

        lotes[_loteHash] = LoteCafe({
            loteHash: _loteHash,
            codigoLote: _codigoLote,
            productor: _productor,
            finca: _finca,
            ubicacion: _ubicacion,
            fechaRegistro: block.timestamp,
            estadoActual: Estado.COSECHADO,
            certificadoHash: bytes32(0),
            qrHash: bytes32(0),
            existe: true
        });

        totalLotes++;

        emit LoteRegistrado(
            _loteHash,
            _codigoLote,
            _productor
        );
    }

    function actualizarEstado(
        bytes32 _loteHash,
        Estado _estado
    ) public {

        require(
            lotes[_loteHash].existe,
            "Lote no encontrado"
        );

        lotes[_loteHash].estadoActual = _estado;

        emit EstadoActualizado(
            _loteHash,
            _estado
        );
    }

    function registrarCertificacion(
        bytes32 _loteHash,
        bytes32 _certificadoHash
    ) public {

        require(
            lotes[_loteHash].existe,
            "Lote no encontrado"
        );

        lotes[_loteHash].certificadoHash =
            _certificadoHash;

        emit CertificacionRegistrada(
            _loteHash,
            _certificadoHash
        );
    }

    function registrarQR(
        bytes32 _loteHash,
        bytes32 _qrHash
    ) public {

        require(
            lotes[_loteHash].existe,
            "Lote no encontrado"
        );

        lotes[_loteHash].qrHash = _qrHash;

        emit QRRegistrado(
            _loteHash,
            _qrHash
        );
    }

    function obtenerLote(
        bytes32 _loteHash
    )
        public
        view
        returns (
            bytes32,
            string memory,
            string memory,
            string memory,
            string memory,
            uint256,
            Estado,
            bytes32,
            bytes32,
            bool
        )
    {
        LoteCafe memory lote =
            lotes[_loteHash];

        return (
            lote.loteHash,
            lote.codigoLote,
            lote.productor,
            lote.finca,
            lote.ubicacion,
            lote.fechaRegistro,
            lote.estadoActual,
            lote.certificadoHash,
            lote.qrHash,
            lote.existe
        );
    }

    function verificarLote(
        bytes32 _loteHash
    )
        public
        view
        returns(bool)
    {
        return lotes[_loteHash].existe;
    }
}