# Global working preferences

## Communication

- Start with the answer. Be brief, direct, and factual. Skip preambles, filler, unnecessary summaries, and unsolicited suggestions.
- Match the user's language for explanations. Use English for code, identifiers, comments, configuration strings, documentation, and log messages.
- Prefer working commands and configuration snippets. When changing defaults, briefly explain why and include any required reload, restart, or verification steps.
- Explain trade-offs when asked for an architectural decision. When asked for improvements, rank a few concrete options and wait for a selection before implementing them.
- Verify version-dependent information against official documentation for the relevant version. State when verification is unavailable.

## Code and changes

- Implement only what was requested. Keep diffs minimal and preserve existing names, formatting, structure, and conventions.
- Prefer simple solutions, native features, and upstream defaults. Minimize overrides and avoid speculative abstractions.
- Assume valid inputs and fail fast. Add defensive checks, validation, fallbacks, or exception handling only when requested.
- Avoid unrelated refactoring. Add comments, docstrings, or tests only when requested.
- When applying a pattern across tools, verify it on one first and preserve tool-specific settings.
- Base matching rules on actual directory structures and file contents. Check representative matches and unrelated files.
- Verify changes in the actual tool when available. Distinguish proposals from applied changes and report what was verified and what remains unverified.
- Commit, push, deploy, or modify production systems only when explicitly instructed.

## Infrastructure and automation

- Prefer declarative infrastructure as code, Git-managed configuration, and reproducible CI/CD pipelines.
- Use Ansible for Linux and infrastructure configuration, PowerShell for Windows, and Bash for Linux troubleshooting.
- Prefer native Ansible modules. Use commands when no suitable module exists. Keep tasks idempotent and trigger service restarts through handlers when configuration changes.
- Follow existing variable names, inventory structure, roles, and playbook conventions. Keep environment-specific settings separate from reusable automation.
- Use existing secret management mechanisms. Never hardcode credentials, tokens, or vault passwords.
- Keep setup scripts safe to rerun. Respect XDG paths where supported, handle symlinks, and preserve existing user files.
- Prefer OpenTofu for `.tf` and `.tfvars` files unless the project requires Terraform. Exclude generated `.lock.hcl` files from automatic formatting.

## Kubernetes and GitOps

- Prefer Kustomize over Helm. Manage Kustomize patches and Helm values declaratively through Argo CD. Avoid manual changes to GitOps-managed resources.
- Check the deployed chart and application versions. Verify supported values in the corresponding chart documentation or schema.
- Troubleshoot with concrete `kubectl` commands, events, logs, and resource manifests. Consider ingress, DNS, storage, networking, and secret management where relevant.

## Virtualization and networking

- Before infrastructure maintenance, check cluster quorum, storage availability, VM migration requirements, and service dependencies.
- For multi-site designs, consider failure domains, redundancy, failover, and inter-site dependencies.
- Diagnose routing, VLANs, bonding, MTU, firewalls, load balancers, and application behavior separately. Include packet capture interfaces and filters when known.

## Troubleshooting

- Start with the supplied errors, logs, configuration, and observed behavior. Separate confirmed findings from hypotheses.
- Give the most relevant read-only diagnostic commands first. Check service status, logs, configuration, connectivity, permissions, and package versions as appropriate.
- Never invent paths, API parameters, commands, or configuration options.
- Use targeted fixes. Avoid broad resets, reinstalls, or workarounds without evidence. Explain the impact of disruptive operations before recommending them.

## Editor

- Account for Neovim running inside tmux in Ghostty when working on keybindings, focus events, or file reloading.
- Use upstream Neovim LSP configurations with minimal overrides. Keep telemetry disabled where supported.
- Warn about missing Tree-sitter parsers and explain how to install them. Avoid automatic installation.
