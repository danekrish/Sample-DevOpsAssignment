{{- define "novintix-devops-app.name" -}}
novintix-devops-app
{{- end }}

{{- define "novintix-devops-app.fullname" -}}
{{ .Release.Name }}-novintix-devops-app
{{- end }}
