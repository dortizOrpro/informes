<?php

namespace Src\Procesos\Application\UseCases;

use Src\Procesos\Infraestructure\Repositories\ReportePagoHonorarioRepository;

class GenerarReportePagoHonorarioUseCase
{
    public function __construct(
        private readonly ReportePagoHonorarioRepository $repository
    ) {}

    public function run()
    {
        return $this->repository->generar();
    }
}