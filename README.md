# Linux & System Administration

[Start the course](https://mahyad.uk/linux-learning/) · [Practice projects](https://mahyad.uk/linux-learning/labs/)

Sixty lessons in twelve weeks, from navigating the filesystem to recovering a failed reporting service. Each lesson includes three annotated command examples, a troubleshooting case, an exercise, an interview answer and a ten-question quiz with revision prompts. Study time is an estimate including practice.

## Practice locally

Use a disposable Ubuntu or Debian virtual machine with Bash and systemd. Examples assume GNU utilities. Some optional exercises use acl, cron, curl, logrotate, python3, rsync or sysstat. The site provides sample evidence when a tool or a running service is unavailable.

Read the scripts in [labs](labs/) first. From the repository root run the following as an ordinary user.

```bash
export LABS="$PWD/labs"
bash "$LABS/setup.sh"
```

Use the printed temporary directory to find week01 through week12. Each setup creates a separate practice tree. Run `bash labs/verify.sh` from the repository root for automated fixture, archive and publishing checks. The final lab models a destination check with directories. It does not mount disks or operate a live service.

To preview the course, run `python3 -m http.server 8080 --bind 127.0.0.1` and open http://127.0.0.1:8080/. Lesson completion is saved in this browser only.

Author: Mahyad Mirzabagheri
