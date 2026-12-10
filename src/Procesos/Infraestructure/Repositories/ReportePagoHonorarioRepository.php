<?php

namespace Src\Procesos\Infraestructure\Repositories;

use Carbon\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Spatie\SimpleExcel\SimpleExcelWriter;

class ReportePagoHonorarioRepository
{
    public function generar()
    {
        $sql = file_get_contents(
            resource_path('sql/pagos/pago-honorario.sql')
        );

        $data = DB::select($sql);

        $name = 'REPORTE_PAGO_HONORARIO_' . now()->format('Ymd') . '.xlsx';

        $filePath = Storage::disk('public')->path($name);

        SimpleExcelWriter::create($filePath)
            ->addRows(array_map(fn ($row) => (array) $row, $data))
            ->close();

        return Storage::disk('public')->download($name, $name);
    }
}