cheatsheet do
  title 'ClosedLoop AI CLI'
  docset_file_name 'ClosedLoop_AI_CLI'
  keyword 'closedloop'
  introduction 'Reference for the ClosedLoop AI CLI. `cl` is a short form of `closedloop`. Remote operations require the appropriate account, workspace and permissions.'

  category do
    id "Installation and Help"

    entry do
      command "npm install -g @closedloop-ai/cli"
      name "Install the CLI"
      notes "Requires Node.js 22.12 or newer. Installs the closedloop command and its cl alias."
    end

    entry do
      command "closedloop --version"
      name "Show the installed version"
    end

    entry do
      command "closedloop <command> --help"
      name "Read command help"
      notes "Replace <command> with a command group, such as insights. Help includes examples."
    end

    entry do
      command "closedloop --help --all"
      name "Read the full CLI context"
      notes "Explains the product vocabulary and the order of the work."
    end

    entry do
      command "closedloop <command> --json"
      name "Request JSON output"
      notes "Append --json to the command you want to run; keep its normal arguments and options."
    end

  end

  category do
    id "Account and Workspace"

    entry do
      command "closedloop login you@example.com"
      name "Sign in or create an account"
      notes "Uses the normal browser or email-code flow. A new account prompts for the data region; a workspace cannot later move between regions."
    end

    entry do
      command "closedloop whoami"
      name "Inspect the current identity"
      notes "Shows the active account, workspace, role, plan and region."
    end

    entry do
      command "closedloop accounts"
      name "List accounts on this computer"
    end

    entry do
      command "closedloop use <email>"
      name "Switch the active account"
      notes "Changes which saved account subsequent commands use."
    end

    entry do
      command "closedloop workspace"
      name "Inspect the active workspace"
      notes "The CLI workspace is independent of the workspace selected in the web app."
    end

    entry do
      command "closedloop workspace --switch"
      name "Switch workspace"
      notes "Changes the workspace used by later CLI commands; check it before reading or writing records."
    end

  end

  category do
    id "Setup"

    entry do
      command "closedloop status"
      name "Inspect setup and background work"
      notes "Reports completed, outstanding, failed and currently unknown setup states."
    end

    entry do
      command "closedloop next"
      name "Show the next setup actions"
      notes "Shows what to do now, with problems first."
    end

    entry do
      command "closedloop products"
      name "Read the product structure"
      notes "Product confirmation is a separate operation; do not treat this reference as permission to confirm or change it."
    end

    entry do
      command "closedloop integrations list --available"
      name "List available integrations"
      notes "Connecting an integration is a separate authorization and data-access decision."
    end

    entry do
      command "closedloop backfills"
      name "Inspect history imports"
      notes "Shows import progress."
    end

  end

  category do
    id "Product Insights"

    entry do
      command "closedloop insights search \"export\" --last month"
      name "Search recent product insights"
      notes "Uses the selected workspace and query scope; an empty result is not proof of universal absence."
    end

    entry do
      command "closedloop insights search --include-done"
      name "Include done insights"
      notes "Done insights are otherwise excluded from normal search results."
    end

    entry do
      command "closedloop insights show <id>"
      name "Read one product insight"
      notes "Copy the id from a list or search result."
    end

    entry do
      command "closedloop insights show <id> --transcript"
      name "Read its source conversation"
      notes "May return private customer material. Keep the output within its authorized audience."
    end

  end

  category do
    id "Goals and Work Records"

    entry do
      command "closedloop goals list"
      name "List goals"
    end

    entry do
      command "closedloop goals show <id>"
      name "Read one goal"
    end

    entry do
      command "closedloop goals tree <goal>"
      name "Read the goal tree"
      notes "Shows the work organized under a goal."
    end

    entry do
      command "closedloop solutions list --standalone"
      name "List standalone work records"
    end

    entry do
      command "closedloop solutions list --link <url>"
      name "Find a work record by link"
      notes "Check for an existing record before creating another for the same work."
    end

    entry do
      command "closedloop solutions create --description \"<what and why>\" --link <url>"
      name "Create a work record"
      notes "Writes a record. Use an accurate description and the actual work link; do not infer that a goal or customer problem was solved."
    end

  end

  category do
    id "Data and Insight Changes"

    entry do
      command "closedloop ingest --file interviews.csv --wait"
      name "Import records and wait for analysis"
      notes "Writes data and can use analysis credits. A CSV needs a header row and a content column; supply only records you are allowed to upload."
    end

    entry do
      command "closedloop insights edit <id> --status done --reason \"<reason>\""
      name "Mark a solved insight done"
      notes "Writes a status and reason. Use evidence that the product already solves it; done insights stop counting."
    end

    entry do
      command "closedloop insights edit <id> --status open"
      name "Reopen an insight"
      notes "Writes the status. An option supplied replaces its stored value; omitted options keep their values."
    end

  end

  category do
    id "Usage and Feedback"

    entry do
      command "closedloop usage"
      name "Read credit usage"
      notes "Shows usage for the current period."
    end

    entry do
      command "closedloop plan"
      name "Read the current plan"
    end

    entry do
      command "closedloop feedback \"<what happened>\""
      name "Report a product problem"
      notes "Sends feedback to the ClosedLoop AI team. Leave credentials and unnecessary customer data out."
    end

  end

  notes <<-'END'
## Usage notes

Replace angle-bracket placeholders with actual values. The installation and login commands change local state; ingestion, status edits, record creation and feedback have the effects described beside them. Read-only lookups do not authorize those changes.

Do not paste access tokens, passwords or private customer transcripts into public issues or notes. Preserve the error and query scope when a lookup fails or returns partial data.

## References

- [CLI command reference](https://closedloop.sh/docs/cli/commands)
- [Installation and account setup](https://closedloop.sh/docs/cli/overview)

Command names and examples follow the public documentation observed on December 18–19, 2026. This reference does not claim that every command was executed or that a particular installed version was tested.
END
end
