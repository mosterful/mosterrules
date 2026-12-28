# Values

Fill these in before applying the template. Adapters use the placeholders in the second column.

| Value                    | Placeholder                                   | Your value |
| ------------------------ | --------------------------------------------- | ---------- |
| GitHub App name          | `<App Name>`                                  |            |
| App slug                 | `<app-slug>`                                  |            |
| App ID secret name       | `<APP_NAME>_APP_ID`                           |            |
| Private key secret name  | `<APP_NAME>_PRIVATE_KEY_B64`                  |            |
| Owner login              | `<owner>`                                     |            |
| Repository name          | `<repo>`                                      |            |
| Repository               | `<owner>/<repo>`                              |            |
| Default branch           | `<default-branch>`                            |            |
| Git flow                 | GitHub Flow or Project GIT Flow               |            |
| Required checks          | extra check names, if any                     |            |
| Include 3PS              | yes or no                                     |            |
| LLM Wiki add-on          | yes or no                                     |            |
| Biome                    | copy the files, or call the reusable workflow |            |
| Workflow host owner      | `<workflow-owner>`                            |            |
| Workflow host repository | `<workflow-repo>`                             |            |

Name the two secret names from the GitHub App name: uppercase it, replace spaces with underscores, and use that as the prefix. An App named `Example Bot` uses `EXAMPLE_BOT_APP_ID` and `EXAMPLE_BOT_PRIVATE_KEY_B64`.

The default branch is `master` or `main`, or the name the applying repository ships from. Fill `<default-branch>` with that name. GitHub Flow uses that one long-lived branch. Project GIT Flow also keeps `qa`.

`<repo>` is the applying repository name. `<owner>/<repo>` is that owner and repository together. Adapters that ask for `<owner>` and `<repo>` take those two values from this table.

When Biome calls the reusable workflow, `<workflow-owner>` and `<workflow-repo>` are the owner and repository that host that workflow. They are separate from the applying repository's `<owner>` and `<repo>`.

When the Biome adapter is chosen, required checks include the Biome check named in [Biome](adapters/biome.md): `biome` when the workflow file is copied, and `biome / biome` when the reusable workflow is called. Under Project GIT Flow, required checks on `qa` also include `high-risk-path-gate`. Add another check only when it reports on every pull request.

3PS is optional. Batteries included, but removable. Write `no` to leave it out.

The LLM Wiki add-on is optional. Write `yes` only when the project is an LLM Wiki.
