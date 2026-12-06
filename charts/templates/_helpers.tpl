{{/* Use the dependency name unless the operator changes it. */}}
{{- define "jenkins-wrapper.upstreamName" -}}
{{- default "jenkins" .Values.jenkins.nameOverride -}}
{{- end -}}

{{/* Match the upstream fullname so wrapper resources use the same names. */}}
{{- define "jenkins-wrapper.upstreamFullname" -}}
{{- if .Values.jenkins.fullnameOverride -}}
{{- .Values.jenkins.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := include "jenkins-wrapper.upstreamName" . -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/* Active profile: global.activeProfile wins over activeProfile. */}}
{{- define "jenkins-wrapper.activeProfile" -}}
{{- dig "activeProfile" "" (.Values.global | default dict) | default .Values.activeProfile -}}
{{- end -}}

{{/* Namespace of the Kaniko builder pods. builder-medium and builder-large must use the same one. */}}
{{- define "jenkins-wrapper.buildNamespace" -}}
{{- $agents := .Values.jenkins.additionalAgents -}}
{{- $ns := required "jenkins.additionalAgents.builder.namespace is required" $agents.builder.namespace -}}
{{- range $name := list "builder-medium" "builder-large" -}}
{{- if ne (index $agents $name).namespace $ns -}}
{{- fail (printf "jenkins.additionalAgents.%s.namespace must be %s, the same as builder" $name $ns) -}}
{{- end -}}
{{- end -}}
{{- $ns -}}
{{- end -}}

{{/* Pod label that every agent pod has (upstream agent component). */}}
{{- define "jenkins-wrapper.agentLabel" -}}
{{- printf "jenkins/%s-%s" .Release.Name .Values.jenkins.agent.componentName -}}
{{- end -}}

{{/* Use the label watched by the upstream configuration reload sidecar. */}}
{{- define "jenkins-wrapper.jcascLabel" -}}
{{- printf "%s-jenkins-config" (include "jenkins-wrapper.upstreamFullname" .) -}}
{{- end -}}

{{/* NetworkPolicy egress rules (templates/networkpolicy.yaml). */}}
{{- define "jenkins-wrapper.np.dns" }}
- to:
    - namespaceSelector:
        matchLabels:
          kubernetes.io/metadata.name: kube-system
      podSelector:
        matchLabels:
          k8s-app: kube-dns
  ports:
    - { port: 53, protocol: UDP }
    - { port: 53, protocol: TCP }
{{- end }}
{{- define "jenkins-wrapper.np.apiServer" }}
{{- $api := .Values.networkPolicy.apiServer }}
{{- $cidrs := dig "apiServerCidrs" list (.Values.global | default dict) | default $api.cidrs }}
- {{- if $cidrs }}
  to:
    {{- range $cidrs }}
    - ipBlock:
        cidr: {{ . }}
    {{- end }}
  {{- end }}
  ports:
    - { port: {{ $api.port }}, protocol: TCP }
{{- end }}
{{- define "jenkins-wrapper.np.traefikAndPublic" }}
{{- $np := .Values.networkPolicy }}
# Internal hosts (Keycloak, Infisical, MinIO, Harbor) resolve to the Traefik load balancer.
- to:
    - namespaceSelector:
        matchLabels:
          kubernetes.io/metadata.name: {{ $np.traefik.namespace }}
      podSelector:
        matchLabels:
          {{- toYaml $np.traefik.podLabels | nindent 10 }}
  ports:
    - { port: {{ $np.traefik.websecurePort }}, protocol: TCP }
# Public internet only. Private and link-local ranges stay blocked.
- to:
    - ipBlock:
        cidr: 0.0.0.0/0
        except:
          {{- toYaml $np.publicEgress.except | nindent 10 }}
{{- end }}
{{- define "jenkins-wrapper.np.agentEgress" }}
{{- $ctl := .Values.jenkins.controller }}
{{- include "jenkins-wrapper.np.dns" . }}
# The controller: HTTP and the agent (JNLP) port.
- to:
    - namespaceSelector:
        matchLabels:
          kubernetes.io/metadata.name: {{ .Release.Namespace }}
      podSelector:
        matchLabels:
          app.kubernetes.io/component: {{ $ctl.componentName }}
          app.kubernetes.io/instance: {{ .Release.Name }}
  ports:
    - { port: {{ $ctl.targetPort }}, protocol: TCP }
    - { port: {{ $ctl.agentListenerPort }}, protocol: TCP }
{{- include "jenkins-wrapper.np.traefikAndPublic" . }}
{{- with .Values.networkPolicy.agentExtraEgress }}
{{ toYaml . }}
{{- end }}
{{- end }}
