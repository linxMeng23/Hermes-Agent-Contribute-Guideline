["issue", "pr", "author", "merged_by", "merged_at", "files", "fix_scope", "desktop"],
(.[].data.search.nodes[]
 | .timelineItems.nodes[0].closer as $pr
 | select($pr.repository.nameWithOwner == "NousResearch/hermes-agent"
          and $pr.mergedBy.login == "teknium1" and $pr.mergedAt != null)
 | [.number, $pr.number, $pr.author.login, $pr.mergedBy.login, $pr.mergedAt,
    $pr.changedFiles, ($pr.title | test("^fix\\([^)]+\\):")), ($pr.title | test("desktop"; "i"))])
| @csv
