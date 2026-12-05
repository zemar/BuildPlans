# BuildPlans instructions

- Keep each Fusion project in its own folder.
- Use one self-contained Python script per project.
- Do not create Python support files.
- Write a sidecar .log beside the Python script when it runs in Fusion.
- Never save log files for OpenSCAD (.scad) runs, renders, or checks, including projects that also contain a Fusion Python script. Keep OpenSCAD output in the console; do not redirect it to a log file.
- Do not create assets, archive, or exports folders.
- Keep mockup.png current when artwork changes.
- Use millimeters for dimensions.
- When asked to run a Fusion script, use:
  http://127.0.0.1:27182/mcp
- Always launch or run Fusion and OpenSCAD outside the sandbox, including Fusion MCP requests and OpenSCAD CLI renders or checks. Use `sandbox_permissions="require_escalated"` on the first attempt to avoid sandbox startup failures and repeated retries.
- Verify generated dimensions and appearance in Fusion.
- Group all bodies for each printable object under one named parent component so the complete object can be selected for Save as Mesh. Preserve separate color bodies within that component.
