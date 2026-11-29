'use strict';

class ApiError extends Error {
    constructor(message, status, data) {
        super(message);
        this.name = 'ApiError';
        this.status = status;
        this.data = data ?? null;
    }
}

const API_BASE_PATH = (document.querySelector('meta[name="base-url"]')?.content || '/').replace(/\/?$/, '/');

function buildUrl(path, params = {}) {
    const url = new URL(path.replace(/^\//, ''), window.location.origin + API_BASE_PATH);

    Object.entries(params).forEach(([key, value]) => {
        if (value !== null && value !== undefined && value !== '') {
            url.searchParams.set(key, value);
        }
    });

    return url.toString();
}

async function api(method, url, body) {
    const options = { method, headers: { Accept: 'application/json' } };

    if (body !== undefined && body !== null) {
        options.headers['Content-Type'] = 'application/json';
        options.body = JSON.stringify(body);
    }

    let response;

    try {
        response = await fetch(/^https?:\/\//.test(url) ? url : buildUrl(url), options);
    } catch (error) {
        throw new ApiError('Tidak dapat terhubung ke server.', 0);
    }

    const payload = await response.json().catch(() => null);

    if (!response.ok || !payload || payload.status !== true) {
        throw new ApiError(
            payload?.message || `Permintaan gagal (HTTP ${response.status}).`,
            response.status,
            payload?.data
        );
    }

    return payload;
}
