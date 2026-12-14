# Lab Checklist

Copy this list into each lab and check items off as you go.

Each lab folder holds `code/` (infrastructure code and config files), `screenshots/` (evidence images), `notes.txt` (raw notes, messy is fine), and `README.md` (the polished write-up).

## Steps
- [ ] 1. Create the lab folder: `bash new-lab.sh <short-name> "<Title>"`
- [ ] 2. Fill in the goal and the AWS services used at the top of the lab README
- [ ] 3. Build it: write your infrastructure code or do the console work, saving files to `code/`
- [ ] 4. Keep raw notes in `notes.txt` as you go: errors, what you tried, what fixed it,
         and which screenshots you saved and what each one shows
- [ ] 5. Save screenshots to `screenshots/` as evidence, and reference them in the write-up with captions
- [ ] 6. Write the final README from your notes, then tag the release:
         `git tag <lab-tag> && git push origin <lab-tag>`

## Wrap-up checks
- [ ] Tear down all resources and confirm nothing is still billing
- [ ] Check for secrets before pushing: no keys, account IDs, credential files, or private keys
- [ ] Add a row for the lab to the root README table