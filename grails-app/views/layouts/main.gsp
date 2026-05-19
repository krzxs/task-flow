<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><g:layoutTitle default="TaskFlow"/></title>
    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>
    <asset:stylesheet src="application.css"/>
    <g:layoutHead/>
</head>

<body>

<nav class="navbar navbar-expand-lg bg-body border-bottom shadow-sm py-4">
    <div class="container-lg">
        <a class="navbar-brand d-flex align-items-center gap-3" href="${request.contextPath}/">
            <asset:image class="img-fluid" src="taskflow.svg" alt="TaskFlow Logo"/>
            <div class="d-flex flex-column lh-1">
                <h4 class="fw-bold mb-0">Task Flow</h4>
                <small class="text-muted mt-0">Organize and track your tasks</small>
            </div>

        </a>
    </div>
</nav>

<div class="bg-body-tertiary">
    <div class="container-lg py-4">
        <g:flashMessages/>
        <g:layoutBody/>
    </div>
</div>

<footer class="border-top py-5" role="contentinfo">
    <div class="container-lg">
        <div class="container-lg d-flex justify-content-between align-items-center text-muted small">
            <span>© 2026 Task Flow</span>
            <span>Krzysztof Rosłon (s31006)</span>
            <span>Built with Grails</span>
        </div>
    </div>
</footer>

<div id="spinner" class="position-absolute top-0 end-0 p-1" style="display:none;">
    <div class="spinner-border spinner-border-sm" role="status">
        <span class="visually-hidden">Loading...</span>
    </div>
</div>
<asset:javascript src="application.js"/>
</body>
</html>
