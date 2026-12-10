<?php

namespace Src\Informes\Infraestructure\Controllers;

use Src\Procesos\Infraestructure\Repositories\ReportePagoHonorarioRepository;

class ReportePagoHonorarioController
{
    public function __construct(
        private ReportePagoHonorarioRepository $useCase
    ) {}

    public function __invoke()
    {
        return $this->useCase->generar();
    }
}