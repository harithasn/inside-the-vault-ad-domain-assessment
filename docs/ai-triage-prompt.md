# AI Telemetry Correlation Prompt

Use the following prompt with PsInfo, PsLoggedOn, and PsList exports from an authorized lab:

```text
Analyze the uploaded PsInfo, PsLoggedOn, and PsList outputs from my Windows Server 2022 AD lab.
Identify:
- Suspicious or unusual users/processes
- Potential security risks or indicators of compromise
- Important/normal Windows processes
- Any findings that require further investigation
Correlate the three outputs where possible. For each finding, explain briefly why it is important and cite the relevant evidence from the files.
Finally, give me a short summary of the critical, suspicious, and normal findings. Do not assume or invent information that is not present in the files.
```
