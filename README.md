# Fabric to Bitbucket Git Bridge

This repository uses GitHub as a bridge between Microsoft Fabric and Bitbucket. Fabric's native Git integration supports GitHub and Azure DevOps. The Fabric workspace connects to this GitHub repository, and GitHub Actions handles the Bitbucket side of the bridge. [Supported Git providers](https://learn.microsoft.com/en-us/fabric/cicd/git-integration/git-get-started#git-prerequisites)

## Sync directions

| Direction | Status | Behavior |
| --- | --- | --- |
| Fabric → GitHub → Bitbucket | Enabled | Commit changes from Fabric Source control to the connected GitHub branch. [Mirror to Bitbucket](.github/workflows/mirror.yml) runs on a GitHub push and pushes the same ref to Bitbucket. |
| Bitbucket → GitHub → Fabric | Reverse workflow disabled | If enabled, [Sync From Bitbucket](.github/workflows/sync-from-bitbucket.yml) is configured to fetch Bitbucket's `recovery-main`, merge it into the workflow checkout, and push the result to GitHub's `feature1` branch. Fabric can then pull from GitHub when its workspace is connected to the branch containing the changes. |

Both workflows reference the `BITBUCKET_TOKEN` GitHub Actions secret for Bitbucket authentication.

## Commit from Fabric

1. In the connected Fabric workspace, open **Source control → Changes**.
2. Select the Fabric items to commit, enter a message, and select **Commit**.
3. Open the commit link next to **Last synced** to verify the changed files and commit ID on GitHub.
4. Check the [Mirror to Bitbucket workflow runs](https://github.com/ahmadaahmad/fabric-sync-bridge/actions/workflows/mirror.yml) to confirm the push reached Bitbucket.

For a GitHub-only maintenance commit, use [GitHub's per-commit skip marker](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/skip-workflow-runs) to skip the push-triggered mirror.

## Power BI project layout

| Path | Contents |
| --- | --- |
| [Financial Performance.pbip](Financial%20Performance.pbip) | Power BI Desktop entry point for the Financial Performance project. |
| [Financial Performance.Report](Financial%20Performance.Report/) and [Financial Performance.SemanticModel](Financial%20Performance.SemanticModel/) | The report and model definitions referenced by the project. Keep the folders together when opening or moving the PBIP project. |
| [Financial Performance.pbix](Financial%20Performance.pbix) | Standalone Power BI Desktop file. |
| [skjhj.Report](skjhj.Report/) and [jd.SemanticModel](jd.SemanticModel/) | Separate report and semantic model pair. |
| [pie_test.SemanticModel](pie_test.SemanticModel/) and [test_sync.Dataflow](test_sync.Dataflow/) | Additional Fabric test items. |
| [Staging lakehouse](StagingLakehouseForDataflows_20260407060750.Lakehouse/) and [staging warehouse](StagingWarehouseForDataflows_20260407060815.Warehouse/) | Fabric staging item definitions. |

Open `Financial Performance.pbip` in Power BI Desktop to work with the main report and model. Configure access to the model's data sources and refresh it when you need to load report data.
