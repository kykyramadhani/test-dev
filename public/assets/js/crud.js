'use strict';

const CrudPage = (() => {
    const DEBOUNCE_MS = 300;
    const LOOKUP_LIMIT = 10;
    const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const DATE_PATTERN = /^\d{4}-\d{2}-\d{2}$/;

    const numberFormat = new Intl.NumberFormat('id-ID');
    const currencyFormat = new Intl.NumberFormat('id-ID', {
        style: 'currency',
        currency: 'IDR',
        maximumFractionDigits: 0,
    });

    const sourceCache = new Map();

    const sources = {
        branch: { resource: 'branch', value: 'BranchID', label: 'BranchFullName' },
        departments: { resource: 'departments', value: 'dept_id', label: 'dept_name' },
        office: { resource: 'office', value: 'OfficeID', label: 'OfficeDescription' },
        position: { resource: 'position', value: 'PositionID', label: 'PositionDescription' },
        genderType: { resource: 'gender-type', value: 'GenderTypeID', label: 'GenderTypeDescription' },
        maritalStatus: { resource: 'marital-status', value: 'MaritalStatusID', label: 'MaritalStatusDescription' },
        plafond: {
            resource: 'plafond',
            value: 'PlafondID',
            label: (item) => `${item.PlafondDescription} (${currencyFormat.format(Number(item.Amount))})`,
        },
        karyawan: {
            resource: 'karyawan',
            value: 'KaryawanID',
            label: (item) => `${item.KaryawanID} - ${item.NamaLengkap}`,
        },
    };

    const presets = {
        detailKaryawan: [
            { name: 'FirstName', label: 'Nama Depan', required: true, maxLength: 50, col: 4 },
            { name: 'MiddleName', label: 'Nama Tengah', maxLength: 50, col: 4 },
            { name: 'LastName', label: 'Nama Belakang', maxLength: 50, col: 4 },
            { name: 'EmailAddress', label: 'Email', type: 'email', maxLength: 50, col: 6 },
            { name: 'Phone', label: 'Telepon', maxLength: 50, col: 3 },
            { name: 'HP', label: 'Nomor HP', maxLength: 100, col: 3 },
            { name: 'BirthPlace', label: 'Tempat Lahir', maxLength: 200, col: 6 },
            { name: 'BirthDate', label: 'Tanggal Lahir', type: 'date', notFuture: true, col: 6 },
            { name: 'Gender', label: 'Gender', type: 'select', source: sources.genderType, col: 6 },
            { name: 'MaritalStatus', label: 'Status Pernikahan', type: 'select', source: sources.maritalStatus, col: 6 },
            { name: 'Other', label: 'Keterangan Lain', maxLength: 60, col: 12 },
        ],
    };

    function debounce(callback, wait) {
        let timer = null;

        return (...args) => {
            clearTimeout(timer);
            timer = setTimeout(() => callback(...args), wait);
        };
    }

    function el(tag, options = {}, children = []) {
        const element = document.createElement(tag);
        const { text, className, dataset, ...attributes } = options;

        if (className) {
            element.className = className;
        }

        if (text !== undefined && text !== null) {
            element.textContent = String(text);
        }

        Object.entries(dataset || {}).forEach(([key, value]) => {
            element.dataset[key] = value;
        });

        Object.entries(attributes).forEach(([key, value]) => {
            if (value === true) {
                element.setAttribute(key, '');
            } else if (value !== false && value !== null && value !== undefined) {
                element.setAttribute(key, String(value));
            }
        });

        children.filter(Boolean).forEach((child) => element.append(child));

        return element;
    }

    function spinner() {
        return el('span', { className: 'spinner-border spinner-border-sm d-none me-1', 'aria-hidden': 'true' });
    }

    function setBusy(button, busy) {
        button.disabled = busy;
        button.setAttribute('aria-busy', busy ? 'true' : 'false');
        button.querySelector('.spinner-border')?.classList.toggle('d-none', !busy);
    }

    function notify(message, type = 'success') {
        const isError = type === 'danger';
        const toast = el(
            'div',
            {
                className: `toast align-items-center text-bg-${type} border-0`,
                role: isError ? 'alert' : 'status',
                'aria-live': isError ? 'assertive' : 'polite',
                'aria-atomic': 'true',
            },
            [
                el('div', { className: 'd-flex' }, [
                    el('div', { className: 'toast-body', text: message }),
                    el('button', {
                        type: 'button',
                        className: 'btn-close btn-close-white me-2 m-auto',
                        'data-bs-dismiss': 'toast',
                        'aria-label': 'Tutup',
                    }),
                ]),
            ]
        );

        document.getElementById('toastContainer').append(toast);
        toast.addEventListener('hidden.bs.toast', () => toast.remove());
        bootstrap.Toast.getOrCreateInstance(toast, { delay: isError ? 6000 : 3500 }).show();
    }

    function labelOf(source, item) {
        return typeof source.label === 'function' ? source.label(item) : item[source.label];
    }

    function loadSource(source) {
        if (!sourceCache.has(source.resource)) {
            const request = api('GET', `api/${source.resource}`)
                .then((result) => result.data.items)
                .catch((error) => {
                    sourceCache.delete(source.resource);
                    throw error;
                });

            sourceCache.set(source.resource, request);
        }

        return sourceCache.get(source.resource);
    }

    function fillOptions(select, items, source, placeholder) {
        const current = select.value;

        select.replaceChildren(
            new Option(placeholder, ''),
            ...items.map((item) => new Option(labelOf(source, item), item[source.value]))
        );

        select.value = current;
    }

    function formatCell(column, row) {
        const value = row[column.field];

        if (value === null || value === undefined) {
            return '';
        }

        switch (column.format) {
            case 'currency':
                return currencyFormat.format(Number(value));
            case 'boolean':
                return Number(value) === 1 ? 'Ya' : 'Tidak';
            case 'date':
                return String(value).slice(0, 10);
            default:
                return String(value);
        }
    }

    function validateField(field, value) {
        const isEmpty = value === '' || value === null || value === undefined;

        if (field.required && isEmpty) {
            return `${field.label} wajib diisi.`;
        }

        if (isEmpty || field.type === 'checkbox') {
            return null;
        }

        if (field.maxLength && String(value).length > field.maxLength) {
            return `${field.label} maksimal ${field.maxLength} karakter.`;
        }

        if (field.type === 'email' && !EMAIL_PATTERN.test(value)) {
            return `${field.label} tidak valid.`;
        }

        if (field.type === 'date') {
            const date = new Date(`${value}T00:00:00`);

            if (!DATE_PATTERN.test(value) || Number.isNaN(date.getTime())) {
                return `${field.label} harus berformat YYYY-MM-DD.`;
            }

            const today = new Date();
            today.setHours(0, 0, 0, 0);

            if (field.notFuture && date > today) {
                return `${field.label} tidak boleh melebihi hari ini.`;
            }
        }

        if (field.type === 'number') {
            if (Number.isNaN(Number(value))) {
                return `${field.label} harus berupa angka.`;
            }

            if (field.min !== undefined && Number(value) < field.min) {
                return `${field.label} minimal ${field.min}.`;
            }
        }

        return null;
    }

    class Page {
        constructor(config) {
            this.config = { pageSize: 10, filters: [], ...config };
            this.state = { page: 1, search: '', filters: {}, total: 0, shown: 0, editingId: null, deleting: null };
            this.requestId = 0;
            this.inputs = new Map();
            this.datalists = new Map();
            this.optionsReady = Promise.resolve();

            this.dom = {
                head: document.getElementById('tableHead'),
                body: document.getElementById('tableBody'),
                info: document.getElementById('tableInfo'),
                pagination: document.getElementById('pagination'),
                search: document.getElementById('searchInput'),
                filters: document.getElementById('filterContainer'),
                addButton: document.getElementById('btnAdd'),
                form: document.getElementById('dataForm'),
                formTitle: document.getElementById('formTitle'),
                formFields: document.getElementById('formFields'),
                saveButton: document.getElementById('btnSave'),
                confirmMessage: document.getElementById('confirmMessage'),
                confirmButton: document.getElementById('btnConfirmDelete'),
            };

            this.formModalElement = document.getElementById('formModal');
            this.formModal = bootstrap.Modal.getOrCreateInstance(this.formModalElement);
            this.confirmModal = bootstrap.Modal.getOrCreateInstance(document.getElementById('confirmModal'));
        }

        start() {
            this.dom.search.placeholder = 'Cari... (tekan / untuk fokus)';
            this.dom.search.setAttribute('aria-keyshortcuts', '/');
            this.renderHead();
            this.buildFilters();
            this.buildForm();
            this.bindEvents();
            this.load();
        }

        bindEvents() {
            this.dom.search.addEventListener('input', debounce(() => {
                const term = this.dom.search.value.trim();

                if (term === this.state.search) {
                    return;
                }

                this.state.search = term;
                this.state.page = 1;
                this.load();
            }, DEBOUNCE_MS));

            document.addEventListener('keydown', (event) => {
                const target = event.target;
                const isTyping = target instanceof HTMLElement
                    && (target.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(target.tagName));

                if (event.key === '/' && !isTyping && !document.querySelector('.modal.show')) {
                    event.preventDefault();
                    this.dom.search.focus();
                }
            });

            this.dom.addButton.addEventListener('click', () => this.openForm(null));

            this.dom.form.addEventListener('submit', (event) => {
                event.preventDefault();
                this.save();
            });

            this.dom.confirmButton.addEventListener('click', () => this.confirmDelete());

            this.dom.pagination.addEventListener('click', (event) => {
                const button = event.target.closest('button[data-page]');

                if (!button || button.disabled) {
                    return;
                }

                this.state.page = Number(button.dataset.page);
                this.load();
            });

            this.formModalElement.addEventListener('shown.bs.modal', () => {
                const first = [...this.inputs.values()].find(({ input }) => !input.readOnly && !input.disabled);
                first?.input.focus();
            });
        }

        renderHead() {
            const cells = this.config.columns.map((column) => el('th', { scope: 'col', text: column.label }));
            cells.push(el('th', { scope: 'col', className: 'text-end', text: 'Aksi' }));
            this.dom.head.replaceChildren(el('tr', {}, cells));
        }

        buildFilters() {
            this.config.filters.forEach((filter) => {
                const select = el('select', { className: 'form-select w-auto', 'aria-label': filter.label });

                if (filter.source) {
                    select.append(new Option(filter.placeholder, ''));
                    loadSource(filter.source)
                        .then((items) => fillOptions(select, items, filter.source, filter.placeholder))
                        .catch((error) => notify(error.message, 'danger'));
                } else {
                    filter.options.forEach(([value, label]) => select.append(new Option(label, value)));
                }

                select.addEventListener('change', () => {
                    this.state.filters[filter.name] = select.value;
                    this.state.page = 1;
                    this.load();
                });

                this.dom.filters.append(select);
            });
        }

        buildForm() {
            const pending = [];

            this.config.fields.forEach((field) => {
                if (field.type === 'heading') {
                    this.dom.formFields.append(el('div', { className: 'col-12' }, [
                        el('h3', { className: 'h6 text-uppercase text-muted border-bottom pb-1 mb-0', text: field.label }),
                    ]));

                    return;
                }

                const id = `field-${field.name}`;
                const feedback = el('div', { className: 'invalid-feedback', id: `${id}-error` });
                const input = this.createControl(field, id);
                const wrapper = el('div', { className: `col-md-${field.col || 6}` });

                if (field.type === 'checkbox') {
                    wrapper.append(el('div', { className: 'form-check form-switch mt-md-4 pt-md-2' }, [
                        input,
                        el('label', { className: 'form-check-label', for: id, text: field.label }),
                        feedback,
                    ]));
                } else {
                    const label = el('label', { className: 'form-label', for: id, text: field.label });

                    if (field.required) {
                        label.append(el('span', { className: 'text-danger', text: ' *', 'aria-hidden': 'true' }));
                    }

                    wrapper.append(...[label, input, this.datalists.get(field.name), feedback].filter(Boolean));
                }

                if (field.type === 'select' && field.source) {
                    pending.push(
                        loadSource(field.source)
                            .then((items) => fillOptions(input, items, field.source, field.placeholder || `Pilih ${field.label.toLowerCase()}`))
                            .catch((error) => notify(error.message, 'danger'))
                    );
                }

                const clearError = () => {
                    input.classList.remove('is-invalid');
                    input.removeAttribute('aria-invalid');
                    feedback.textContent = '';
                };

                input.addEventListener('input', clearError);
                input.addEventListener('change', clearError);

                this.inputs.set(field.name, { field, input, feedback });
                this.dom.formFields.append(wrapper);
            });

            this.optionsReady = Promise.all(pending);
        }

        createControl(field, id) {
            const common = { id, name: field.name, 'aria-describedby': `${id}-error`, 'aria-required': field.required ? 'true' : null };

            switch (field.type) {
                case 'textarea':
                    return el('textarea', { ...common, className: 'form-control', rows: 2 });
                case 'select': {
                    const select = el('select', { ...common, className: 'form-select' });
                    select.append(new Option(field.placeholder || `Pilih ${field.label.toLowerCase()}`, ''));
                    (field.options || []).forEach(([value, label]) => select.append(new Option(label, value)));

                    return select;
                }
                case 'checkbox': {
                    const checkbox = el('input', { ...common, type: 'checkbox', role: 'switch', className: 'form-check-input' });
                    checkbox.defaultChecked = field.default === 1;

                    return checkbox;
                }
                case 'lookup':
                    return this.createLookup(field, common);
                default:
                    return el('input', {
                        ...common,
                        type: field.type || 'text',
                        className: 'form-control',
                        step: field.type === 'number' ? 'any' : null,
                        autocomplete: 'off',
                    });
            }
        }

        createLookup(field, common) {
            const listId = `${common.id}-options`;
            const datalist = el('datalist', { id: listId });
            const input = el('input', { ...common, type: 'text', className: 'form-control', list: listId, autocomplete: 'off' });
            let lookupId = 0;

            input.addEventListener('input', debounce(async () => {
                const term = input.value.trim();
                const currentLookup = ++lookupId;

                if (term === '' || input.readOnly) {
                    datalist.replaceChildren();

                    return;
                }

                try {
                    const result = await api('GET', buildUrl(`api/${field.source.resource}`, { search: term, size: LOOKUP_LIMIT }));

                    if (currentLookup !== lookupId) {
                        return;
                    }

                    datalist.replaceChildren(...result.data.items.map((item) => {
                        const option = el('option', { text: labelOf(field.source, item) });
                        option.value = item[field.source.value];

                        return option;
                    }));
                } catch (error) {
                    notify(error.message, 'danger');
                }
            }, DEBOUNCE_MS));

            this.datalists.set(field.name, datalist);

            return input;
        }

        async load() {
            const requestId = ++this.requestId;
            const params = {
                search: this.state.search,
                page: this.state.page,
                size: this.config.pageSize,
                ...this.state.filters,
            };

            this.renderMessage('Memuat data...', true);
            this.dom.pagination.replaceChildren();

            try {
                const { data } = await api('GET', buildUrl(`api/${this.config.resource}`, params));

                if (requestId !== this.requestId) {
                    return;
                }

                if (data.items.length === 0 && data.total > 0 && this.state.page > 1) {
                    this.state.page = data.totalPages;
                    this.load();

                    return;
                }

                this.state.total = data.total;
                this.state.shown = data.items.length;
                this.renderRows(data.items);
                this.renderInfo();
                this.renderPagination();
            } catch (error) {
                if (requestId !== this.requestId) {
                    return;
                }

                this.renderMessage('Data gagal dimuat.');
                this.dom.info.textContent = '';
                notify(error.message, 'danger');
            }
        }

        renderMessage(message, loading = false) {
            const cell = el('td', {
                className: 'text-center text-muted py-4',
                colspan: this.config.columns.length + 1,
            });

            if (loading) {
                cell.append(el('span', { className: 'spinner-border spinner-border-sm me-2', 'aria-hidden': 'true' }));
            }

            cell.append(document.createTextNode(message));
            this.dom.body.replaceChildren(el('tr', {}, [cell]));
        }

        renderRows(items) {
            if (items.length === 0) {
                this.renderMessage(this.state.search ? 'Data tidak ditemukan.' : 'Belum ada data.');

                return;
            }

            this.dom.body.replaceChildren(...items.map((row) => this.createRow(row)));
        }

        createRow(row) {
            const tr = el('tr');

            this.config.columns.forEach((column) => {
                const text = formatCell(column, row);
                const variant = column.badge?.[text];

                tr.append(el('td', { className: column.className }, [
                    variant ? el('span', { className: `badge text-bg-${variant}`, text }) : document.createTextNode(text),
                ]));
            });

            const editButton = el('button', { type: 'button', className: 'btn btn-sm btn-outline-primary' }, [spinner(), el('span', { text: 'Ubah' })]);
            const deleteButton = el('button', { type: 'button', className: 'btn btn-sm btn-outline-danger' }, [el('span', { text: 'Hapus' })]);

            editButton.addEventListener('click', () => this.openForm(row[this.config.idField], editButton));
            deleteButton.addEventListener('click', () => this.askDelete(row, tr));

            tr.append(el('td', { className: 'text-end text-nowrap' }, [
                el('div', { className: 'btn-group' }, [editButton, deleteButton]),
            ]));

            return tr;
        }

        renderInfo() {
            const { page, total, shown } = this.state;

            if (total === 0 || shown === 0) {
                this.dom.info.textContent = '';

                return;
            }

            const from = (page - 1) * this.config.pageSize + 1;
            const to = from + shown - 1;
            this.dom.info.textContent = `Menampilkan ${numberFormat.format(from)}–${numberFormat.format(to)} dari ${numberFormat.format(total)} data`;
        }

        renderPagination() {
            const totalPages = Math.ceil(this.state.total / this.config.pageSize);
            const current = this.state.page;

            if (totalPages <= 1) {
                this.dom.pagination.replaceChildren();

                return;
            }

            const pages = new Set([1, totalPages]);

            for (let page = current - 2; page <= current + 2; page += 1) {
                if (page >= 1 && page <= totalPages) {
                    pages.add(page);
                }
            }

            const sorted = [...pages].sort((a, b) => a - b);
            const items = [this.pageItem('‹', current - 1, current === 1, false, 'Halaman sebelumnya')];

            sorted.forEach((page, index) => {
                if (index > 0 && page - sorted[index - 1] > 1) {
                    items.push(el('li', { className: 'page-item disabled' }, [el('span', { className: 'page-link', text: '…' })]));
                }

                items.push(this.pageItem(numberFormat.format(page), page, false, page === current, `Halaman ${page}`));
            });

            items.push(this.pageItem('›', current + 1, current === totalPages, false, 'Halaman berikutnya'));
            this.dom.pagination.replaceChildren(...items);
        }

        pageItem(text, page, disabled, active, label) {
            const button = el('button', {
                type: 'button',
                className: 'page-link',
                text,
                disabled,
                'aria-label': label,
                'aria-current': active ? 'page' : null,
                dataset: { page: String(page) },
            });

            return el('li', { className: `page-item${disabled ? ' disabled' : ''}${active ? ' active' : ''}` }, [button]);
        }

        async openForm(id, trigger) {
            const isEdit = id !== null;

            this.dom.form.reset();
            this.clearErrors();
            this.state.editingId = id;
            this.dom.formTitle.textContent = `${isEdit ? 'Ubah' : 'Tambah'} ${this.config.title}`;

            const idInput = this.inputs.get(this.config.idField).input;
            idInput.readOnly = isEdit;
            idInput.classList.toggle('bg-body-secondary', isEdit);

            await this.optionsReady;

            if (isEdit) {
                setBusy(trigger, true);

                try {
                    const { data } = await api('GET', `api/${this.config.resource}/${encodeURIComponent(id)}`);
                    this.fillForm(data);
                } catch (error) {
                    notify(error.message, 'danger');

                    return;
                } finally {
                    setBusy(trigger, false);
                }
            }

            this.formModal.show();
        }

        fillForm(data) {
            this.inputs.forEach(({ field, input }) => {
                const value = data[field.name];

                if (field.type === 'checkbox') {
                    input.checked = Number(value) === 1;
                } else if (field.type === 'date') {
                    input.value = value ? String(value).slice(0, 10) : '';
                } else if (field.type === 'number') {
                    input.value = value === null || value === undefined ? '' : Number(value);
                } else {
                    input.value = value ?? '';
                }
            });
        }

        collect() {
            const values = {};

            this.inputs.forEach(({ field, input }) => {
                values[field.name] = field.type === 'checkbox' ? (input.checked ? 1 : 0) : input.value.trim();
            });

            return values;
        }

        validate(values) {
            const errors = {};

            this.inputs.forEach(({ field }) => {
                const message = validateField(field, values[field.name]);

                if (message) {
                    errors[field.name] = message;
                }
            });

            return errors;
        }

        showErrors(errors) {
            this.clearErrors();

            Object.entries(errors).forEach(([name, message]) => {
                const entry = this.inputs.get(name);

                if (!entry) {
                    return;
                }

                entry.input.classList.add('is-invalid');
                entry.input.setAttribute('aria-invalid', 'true');
                entry.feedback.textContent = Array.isArray(message) ? message[0] : message;
            });

            const firstInvalid = this.dom.form.querySelector('.is-invalid');
            firstInvalid?.focus();
        }

        clearErrors() {
            this.inputs.forEach(({ input, feedback }) => {
                input.classList.remove('is-invalid');
                input.removeAttribute('aria-invalid');
                feedback.textContent = '';
            });
        }

        async save() {
            const values = this.collect();
            const errors = this.validate(values);

            if (Object.keys(errors).length > 0) {
                this.showErrors(errors);

                return;
            }

            this.clearErrors();

            const isEdit = this.state.editingId !== null;
            const url = isEdit
                ? `api/${this.config.resource}/update/${encodeURIComponent(this.state.editingId)}`
                : `api/${this.config.resource}/add`;

            setBusy(this.dom.saveButton, true);

            try {
                const result = await api('POST', url, values);

                this.formModal.hide();
                notify(result.message);
                this.invalidateOwnSource();
                this.load();
            } catch (error) {
                if (error.status === 422 && error.data) {
                    this.showErrors(error.data);
                }

                notify(error.message, 'danger');
            } finally {
                setBusy(this.dom.saveButton, false);

                if (this.formModalElement.classList.contains('show') && !this.dom.form.querySelector('.is-invalid')) {
                    this.dom.saveButton.focus();
                }
            }
        }

        askDelete(row, tr) {
            const id = row[this.config.idField];
            const name = this.config.displayField ? row[this.config.displayField] : '';
            const target = name ? `${id} - ${name}` : id;

            this.state.deleting = { id, tr };
            this.dom.confirmMessage.textContent = `Yakin ingin menghapus ${this.config.title.toLowerCase()} "${target}"?`;
            this.confirmModal.show();
        }

        async confirmDelete() {
            const target = this.state.deleting;

            if (!target) {
                return;
            }

            setBusy(this.dom.confirmButton, true);

            try {
                const result = await api('POST', `api/${this.config.resource}/delete/${encodeURIComponent(target.id)}`);

                this.confirmModal.hide();
                target.tr.remove();
                this.state.total -= 1;
                this.state.shown -= 1;
                notify(result.message);
                this.invalidateOwnSource();

                if (this.state.shown === 0) {
                    this.load();
                } else {
                    this.renderInfo();
                    this.renderPagination();
                }
            } catch (error) {
                this.confirmModal.hide();
                notify(error.message, 'danger');
            } finally {
                setBusy(this.dom.confirmButton, false);
                this.state.deleting = null;
            }
        }

        invalidateOwnSource() {
            if (!sourceCache.has(this.config.resource)) {
                return;
            }

            sourceCache.delete(this.config.resource);

            this.inputs.forEach(({ field, input }) => {
                if (field.type === 'select' && field.source?.resource === this.config.resource) {
                    loadSource(field.source)
                        .then((items) => fillOptions(input, items, field.source, field.placeholder || `Pilih ${field.label.toLowerCase()}`))
                        .catch((error) => notify(error.message, 'danger'));
                }
            });
        }
    }

    function init(config) {
        const start = () => new Page(config).start();

        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', start);
        } else {
            start();
        }
    }

    return { init, sources, presets };
})();
