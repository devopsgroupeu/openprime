{{/*
Image tag of openprime-app-backend: the version pinned in Chart.yaml, which the
backend chart publishes as its appVersion and image tag, unless image.tag is set.
*/}}
{{- define "openprime.backendTag" -}}
{{- $tag := "" -}}
{{- range .Chart.Dependencies -}}
{{- if eq .Name "openprime-app-backend" -}}{{- $tag = .Version -}}{{- end -}}
{{- end -}}
{{- (index .Values "openprime-app-backend").image.tag | default $tag | toString -}}
{{- end -}}