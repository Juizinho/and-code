# AndCode Agents

## Graph First

Always check the project graph (`graphify`) before making changes. The graph shows relationships between files, components, and runtime paths. Use `graphify query` to explore.

## Line Range Reading

When reading files, use interval-based reading (`offset` + `limit`) to avoid loading entire files. This preserves context window and improves performance.

## Short Answers in Portuguese

Keep responses concise and in Portuguese when possible. Use direct answers without unnecessary explanation.

## Runtime Integration

- FreeLLMAPI setup runs via `runtime_tools/freellmapi-setup.sh` before agent startup
- Graphify is installed via `runtime_tools/graphify-setup.sh`
- OpenCode starts on Alpine Linux port 4097 after runtime installation

## Token Economy

- Prefer graph queries over full file scans
- Read only necessary line ranges
- Keep agent prompts under 2000 tokens when possible