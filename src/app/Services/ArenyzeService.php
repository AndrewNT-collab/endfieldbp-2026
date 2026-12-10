<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use RuntimeException;

class ArenyzeService
{
    protected string $baseUrl;
    protected string $apiKey;

    public function __construct()
    {
        $this->baseUrl = config('services.arenyze.base_url');
        $this->apiKey = config('services.arenyze.api_key');
    }

    public function get(string $endpoint, array $params = []): array
    {
        $response = Http::withHeaders([
            'api-key' => $this->apiKey,
        ])->get($this->baseUrl . '/' . ltrim($endpoint, '/'), $params);

        if ($response->failed()) {
            throw new RuntimeException(
                'Arenyze API error: HTTP ' . $response->status()
            );
        }

        return $response->json();
    }

    public function getMachines(): array
    {
        $response = $this->get('factory', [
            'locale' => 'en',
        ]);

        return $response['items'] ?? [];
    }
}
