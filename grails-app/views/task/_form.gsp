<%@ page import="pl.krzxs.taskflow.TaskStatus; pl.krzxs.taskflow.TaskPriority" %>

<div class="mb-3">
    <label for="title" class="form-label fw-semibold d-inline-flex align-items-center gap-2">
        <i class="bi bi-file-text text-secondary"></i> Task Title <span class="text-danger">*</span>
    </label>
    <input type="text" id="title" name="title" required minlength="2" maxlength="100"
           class="form-control form-control-lg ${task.errors?.hasFieldErrors('title') ? 'is-invalid' : ''}"
           value="${task.title ?: ''}"
           placeholder="Enter a clear, descriptive title..."
           data-counter="titleCounter"/>

    <div class="form-text"><span id="titleCounter">0</span>/100 characters</div>
</div>

<div class="mb-3">
    <label for="description" class="form-label fw-semibold d-inline-flex align-items-center gap-2">
        <i class="bi bi-list-ul text-secondary"></i> Description
    </label>
    <textarea id="description" name="description" rows="4" maxlength="500"
              class="form-control"
              placeholder="Add more details about this task..."
              data-counter="descCounter">${task.description ?: ''}</textarea>

    <div class="form-text"><span id="descCounter">0</span>/500 characters</div>
</div>

<div class="row mb-3 g-3">
    <div class="col-md-6">
        <label class="form-label fw-semibold d-inline-flex align-items-center gap-2">
            <i class="bi bi-list-task text-secondary"></i> Status
        </label>

        <div class="dropdown tf-pretty-select">
            <input type="hidden" name="status" id="statusInput"
                   value="${task.status?.name() ?: 'TODO'}"/>
            <button type="button" id="statusBtn"
                    class="form-select text-start dropdown-toggle d-flex align-items-center"
                    data-bs-toggle="dropdown" aria-expanded="false">
                <span class="status-dot status-${task.status?.name() ?: 'TODO'} me-2"></span>
                <span class="status-label flex-grow-1">${task.status?.toString() ?: 'To Do'}</span>
            </button>
            <ul class="dropdown-menu w-100">
                <g:each in="${statuses}" var="s">
                    <li>
                        <a class="dropdown-item d-flex align-items-center gap-2 status-option"
                           href="#" data-value="${s.name()}" data-label="${s.toString()}">
                            <span class="status-dot status-${s.name()}"></span>
                            <span>${s.toString()}</span>
                        </a>
                    </li>
                </g:each>
            </ul>
        </div>
    </div>

    <div class="col-md-6">
        <label class="form-label fw-semibold d-inline-flex align-items-center gap-2">
            <i class="bi bi-flag text-secondary"></i> Priority
        </label>

        <div class="dropdown tf-pretty-select">
            <input type="hidden" name="priority" id="priorityInput"
                   value="${task.priority?.name() ?: 'MEDIUM'}"/>
            <button type="button" id="priorityBtn"
                    class="form-select text-start dropdown-toggle d-flex align-items-center"
                    data-bs-toggle="dropdown" aria-expanded="false">
                <i class="bi bi-flag-fill priority-flag priority-${task.priority?.name() ?: 'MEDIUM'} me-2"></i>
                <span class="priority-label flex-grow-1">${task.priority?.toString() ?: 'Medium'}</span>
            </button>
            <ul class="dropdown-menu w-100">
                <g:each in="${priorities}" var="p">
                    <li>
                        <a class="dropdown-item d-flex align-items-center gap-2 priority-option"
                           href="#" data-value="${p.name()}" data-label="${p.toString()}">
                            <i class="bi bi-flag-fill priority-flag priority-${p.name()}"></i>
                            <span>${p.toString()}</span>
                        </a>
                    </li>
                </g:each>
            </ul>
        </div>
    </div>
</div>

<div class="row g-3">
    <input type="hidden" name="dueDate" id="dueDateValue"
           value="${task.dueDate ? g.formatDate(date: task.dueDate, format: 'yyyy-MM-dd HH:mm') : ''}"/>

    <div class="col-md-7">
        <label for="dueDatePicker" class="form-label fw-semibold d-inline-flex align-items-center gap-2">
            <i class="bi bi-calendar3 text-secondary"></i> Due Date & Time
        </label>
        <input type="date" id="dueDatePicker" class="form-control"
               value="${task.dueDate ? g.formatDate(date: task.dueDate, format: 'yyyy-MM-dd') : ''}"/>
    </div>

    <div class="col-md-5">
        <label for="dueTimePicker" class="form-label invisible">Time</label>
        <input type="time" id="dueTimePicker" class="form-control"
               value="${task.dueDate ? g.formatDate(date: task.dueDate, format: 'HH:mm') : ''}"/>

        <div class="form-text">Optional (defaults to 00:00)</div>
    </div>
</div>

<div class="d-flex flex-wrap gap-2 mt-3">
    <button type="button" class="quick-chip quick-date" data-offset="0">Today</button>
    <button type="button" class="quick-chip quick-date" data-offset="1">Tomorrow</button>
    <button type="button" class="quick-chip quick-date" data-offset="7">Next Week</button>
    <button type="button" class="quick-chip" id="clearDate">Clear</button>
</div>

<script>
    (function () {
        document.querySelectorAll('[data-counter]').forEach(function (el) {
            var span = document.getElementById(el.dataset.counter);

            function update() {
                span.textContent = el.value.length;
            }

            el.addEventListener('input', update);
            update();
        });

        function bindSelect(prefix, applyIcon) {
            document.querySelectorAll('.' + prefix + '-option').forEach(function (opt) {
                opt.addEventListener('click', function (e) {
                    e.preventDefault();
                    var value = opt.dataset.value;
                    var label = opt.dataset.label;
                    document.getElementById(prefix + 'Input').value = value;
                    var btn = document.getElementById(prefix + 'Btn');
                    btn.querySelector('.' + prefix + '-label').textContent = label;
                    applyIcon(btn, value);
                });
            });
        }

        bindSelect('status', function (btn, v) {
            var dot = btn.querySelector('.status-dot');
            dot.className = 'status-dot me-2 status-' + v;
        });
        bindSelect('priority', function (btn, v) {
            var flag = btn.querySelector('.priority-flag');
            flag.className = 'bi bi-flag-fill priority-flag me-2 priority-' + v;
        });

        var dateInput = document.getElementById('dueDatePicker');
        var timeInput = document.getElementById('dueTimePicker');
        var hiddenInput = document.getElementById('dueDateValue');

        function syncHidden() {
            hiddenInput.value = dateInput.value
                ? dateInput.value + ' ' + (timeInput.value || '00:00')
                : '';
        }

        dateInput.addEventListener('change', syncHidden);
        timeInput.addEventListener('change', syncHidden);

        document.querySelectorAll('.quick-date').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var d = new Date();
                d.setDate(d.getDate() + parseInt(btn.dataset.offset, 10));
                var yyyy = d.getFullYear();
                var mm = String(d.getMonth() + 1).padStart(2, '0');
                var dd = String(d.getDate()).padStart(2, '0');
                dateInput.value = yyyy + '-' + mm + '-' + dd;
                if (!timeInput.value) timeInput.value = '09:00';
                syncHidden();
            });
        });

        document.getElementById('clearDate').addEventListener('click', function () {
            dateInput.value = '';
            timeInput.value = '';
            syncHidden();
        });

        var titleEl = document.getElementById('title');

        function refreshValid() {
            var ok = titleEl.value.trim().length >= 2;
            document.querySelectorAll('.needs-valid-title').forEach(function (b) {
                b.disabled = !ok;
            });
        }

        titleEl.addEventListener('input', refreshValid);
        refreshValid();
    })();
</script>
