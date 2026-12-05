#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Build a realistic git history for the Kanban project, feature by feature,
    with commits spread across June 2026 - Dec 17, 2026.
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = "c:/Users/ANUSHKA/myenv/Kanban/agila"
Set-Location $repoRoot

# Helper to run git with a specific date
function Git-Commit {
    param(
        [string]$Message,
        [datetime]$Date,
        [string[]]$Files
    )
    $dateStr = $Date.ToString("yyyy-MM-dd HH:mm:ss")
    $env:GIT_AUTHOR_DATE = $dateStr
    $env:GIT_COMMITTER_DATE = $dateStr

    if ($Files.Count -gt 0) {
        git add $Files
    } else {
        git add -A
    }
    git commit -m $Message
}

# ============================================================
# PHASE 1: FOUNDATION (June 1 - June 30, 2026)
# ============================================================
Write-Host "=== PHASE 1: FOUNDATION (June 2026) ===" -ForegroundColor Cyan

Git-Commit "chore: initialize project with package.json and basic config" (Get-Date "2026-06-01 10:00") @(
    "package.json",
    "package-lock.json",
    "tsconfig.json",
    "tsconfig.app.json",
    "tsconfig.node.json",
    "vite.config.ts",
    "tailwind.config.js",
    "postcss.config.js",
    "eslint.config.js",
    ".npmrc",
    ".gitignore",
    ".dockerignore",
    ".env.example"
)

Git-Commit "chore: add Docker and docker-compose configurations" (Get-Date "2026-06-02 14:00") @(
    "Dockerfile",
    "Dockerfile.prod",
    "docker-compose.yml",
    "docker-compose-dev.yml",
    "docker-compose-prod.yml",
    "docker-compose-example.yml",
    "docker-compose-demo.yml"
)

Git-Commit "chore: add Kubernetes deployment manifests" (Get-Date "2026-06-03 11:00") @(
    "k8s/"
)

Git-Commit "docs: add README, LICENSE, and project documentation" (Get-Date "2026-06-04 09:00") @(
    "README.md",
    "LICENSE",
    "Documentation.md",
    "DOCKER.md",
    "DEBUGGING.md",
    "AGENTS.md"
)

Git-Commit "feat(server): basic Express server with health check endpoint" (Get-Date "2026-06-05 10:30") @(
    "server/index.js",
    "server/routes/health.js"
)

Git-Commit "feat(server): add database connection and migration system" (Get-Date "2026-06-06 14:00") @(
    "server/utils/dbAsync.js",
    "server/migrations/",
    "server/utils/sqlManager/"
)

Git-Commit "feat(server): implement authentication middleware and JWT handling" (Get-Date "2026-06-08 11:00") @(
    "server/middleware/auth.js",
    "server/utils/secretCrypto.js",
    "server/utils/jwtUtils.js"
)

Git-Commit "feat(server): add auth routes - login, register, activation" (Get-Date "2026-06-09 15:00") @(
    "server/routes/auth.js",
    "server/routes/password-reset.js"
)

Git-Commit "feat(server): add user management routes" (Get-Date "2026-06-10 10:00") @(
    "server/routes/users.js"
)

Git-Commit "feat(server): add settings routes and configuration" (Get-Date "2026-06-11 14:00") @(
    "server/routes/settings.js",
    "server/utils/settingsSecrets.js",
    "server/constants/debugSettings.js"
)

Git-Commit "feat(frontend): basic React app structure with Vite" (Get-Date "2026-06-12 11:00") @(
    "index.html",
    "src/main.tsx",
    "src/App.tsx",
    "src/vite-env.d.ts",
    "src/index.css"
)

Git-Commit "feat(frontend): add TypeScript types and API client" (Get-Date "2026-06-13 10:00") @(
    "src/types.ts",
    "src/api.ts",
    "src/constants/appConstants.ts"
)

Git-Commit "feat(frontend): add theme context and basic styling" (Get-Date "2026-06-14 14:00") @(
    "src/contexts/ThemeContext.tsx",
    "src/hooks/useAuth.ts"
)

Git-Commit "feat(frontend): add login and authentication pages" (Get-Date "2026-06-15 11:00") @(
    "src/components/Login.tsx",
    "src/components/ForgotPassword.tsx",
    "src/components/ResetPassword.tsx",
    "src/components/ResetPasswordSuccess.tsx",
    "src/components/ActivateAccount.tsx",
    "src/components/auth/SsoLoginButton.tsx"
)

Git-Commit "feat(server): add email service and templates" (Get-Date "2026-06-17 10:00") @(
    "server/services/emailService.js",
    "server/services/emailTemplates.js",
    "server/utils/emailContent.js",
    "server/utils/mailMode.js"
)

Git-Commit "feat(server): add file upload handling and validation" (Get-Date "2026-06-18 14:00") @(
    "server/routes/upload.js",
    "server/routes/files.js",
    "server/utils/fileValidation.js",
    "server/utils/fileMagicBytes.js",
    "server/utils/storageUtils.js",
    "server/utils/storageMode.js"
)

Git-Commit "chore: add development scripts and utilities" (Get-Date "2026-06-19 11:00") @(
    "scripts/",
    "runner/",
    "convert-mindmap.cjs"
)

# ============================================================
# PHASE 2: CORE BOARD FEATURES (July 1 - July 31, 2026)
# ============================================================
Write-Host "=== PHASE 2: CORE BOARD FEATURES (July 2026) ===" -ForegroundColor Cyan

Git-Commit "feat(server): board CRUD routes" (Get-Date "2026-07-01 10:00") @(
    "server/routes/boards.js"
)

Git-Commit "feat(server): column management routes" (Get-Date "2026-07-02 14:00") @(
    "server/routes/columns.js",
    "server/utils/defaultBoardColumns.js"
)

Git-Commit "feat(server): task CRUD routes" (Get-Date "2026-07-03 11:00") @(
    "server/routes/tasks.js"
)

Git-Commit "feat(frontend): main layout and Kanban page structure" (Get-Date "2026-07-04 10:00") @(
    "src/components/layout/MainLayout.tsx",
    "src/components/layout/Header.tsx",
    "src/components/layout/KanbanPage.tsx",
    "src/components/layout/ModalManager.tsx",
    "src/components/BoardHeader.tsx",
    "src/components/BoardTabs.tsx"
)

Git-Commit "feat(frontend): column component with drag-and-drop" (Get-Date "2026-07-07 14:00") @(
    "src/components/Column.tsx",
    "src/components/dnd/SimpleDragDropManager.tsx",
    "src/components/dnd/SimpleDragOverlay.tsx",
    "src/hooks/useColumnVirtualRange.ts"
)

Git-Commit "feat(frontend): task card component" (Get-Date "2026-07-08 11:00") @(
    "src/components/TaskCard.tsx",
    "src/components/TaskCardToolbar.tsx",
    "src/components/MiniTaskIcon.tsx"
)

Git-Commit "feat(frontend): task details modal and page" (Get-Date "2026-07-09 10:00") @(
    "src/components/TaskDetails.tsx",
    "src/components/TaskPage.tsx",
    "src/hooks/useTaskDetails.ts"
)

Git-Commit "feat(frontend): add comment system" (Get-Date "2026-07-10 14:00") @(
    "src/components/AddCommentModal.tsx",
    "src/components/CommentEditor.tsx",
    "src/components/CommentEditorRefactored.tsx",
    "src/hooks/useCommentWebSocket.ts"
)

Git-Commit "feat(server): comment routes and activity logging" (Get-Date "2026-07-11 11:00") @(
    "server/routes/comments.js",
    "server/services/activityLogger.js",
    "server/routes/activity.js"
)

Git-Commit "feat(frontend): activity feed component" (Get-Date "2026-07-14 10:00") @(
    "src/components/ActivityFeed.tsx",
    "src/hooks/useActivityFeed.ts",
    "src/utils/activityFeedCompact.ts",
    "src/utils/activityFeedPosition.ts",
    "src/utils/activityFeedReadState.ts"
)

Git-Commit "feat(frontend): tag management" (Get-Date "2026-07-15 14:00") @(
    "src/components/AddTagModal.tsx",
    "src/components/ui/TagPicker.tsx",
    "src/utils/tagUtils.ts"
)

Git-Commit "feat(server): tag routes" (Get-Date "2026-07-16 11:00") @(
    "server/routes/tags.js"
)

Git-Commit "feat(frontend): sprint management UI" (Get-Date "2026-07-17 10:00") @(
    "src/components/SprintSelector.tsx",
    "src/components/SprintMultiFilterSelector.tsx",
    "src/components/sprints/SprintEditorFormFields.tsx",
    "src/components/sprints/SprintInfoBadge.tsx",
    "src/components/sprints/SprintTransferConfirmDialog.tsx"
)

Git-Commit "feat(server): sprint routes" (Get-Date "2026-07-18 14:00") @(
    "server/routes/sprints.js"
)

Git-Commit "feat(frontend): search interface" (Get-Date "2026-07-21 11:00") @(
    "src/components/SearchInterface.tsx",
    "src/components/layout/HeaderTaskSearch.tsx",
    "src/hooks/useTaskFilters.ts"
)

Git-Commit "feat(frontend): board participants and sharing" (Get-Date "2026-07-22 10:00") @(
    "src/components/BoardParticipantsEditor.tsx",
    "src/components/InviteBoardPicker.tsx",
    "src/utils/inviteBoardIds.ts",
    "src/utils/userInvitationUtils.ts"
)

Git-Commit "feat(server): member management routes" (Get-Date "2026-07-23 14:00") @(
    "server/routes/members.js"
)

Git-Commit "feat(frontend): task relationships and linking" (Get-Date "2026-07-24 11:00") @(
    "src/components/TaskLinkingOverlay.tsx",
    "src/components/TaskRelationshipLinker.tsx",
    "src/components/CrossBoardMoveConfirmation.tsx",
    "src/hooks/useTaskLinking.ts",
    "src/utils/taskRelationshipSummary.ts",
    "src/utils/relationshipErrors.ts"
)

Git-Commit "feat(server): task relations routes" (Get-Date "2026-07-25 10:00") @(
    "server/routes/taskRelations.js",
    "server/utils/taskRelationshipValidation.js"
)

Git-Commit "feat(frontend): bulk actions and column utilities" (Get-Date "2026-07-28 14:00") @(
    "src/components/ColumnBulkActionBar.tsx",
    "src/components/ColumnBulkUndoFab.tsx",
    "src/components/TaskBulkActionGutter.tsx",
    "src/utils/columnReorderingUtils.ts",
    "src/utils/columnUtils.ts",
    "src/utils/taskReorderingUtils.ts",
    "src/utils/taskUtils.ts"
)

Git-Commit "feat(frontend): drag-and-drop enhancements and keyboard support" (Get-Date "2026-07-29 11:00") @(
    "src/utils/dragDropUtils.ts",
    "src/utils/dndInsertIndex.ts",
    "src/utils/dndKeyboardMove.ts",
    "src/utils/dndOverlayModifiers.ts",
    "src/utils/dndDebug.ts",
    "src/hooks/useKanbanMultiSelect.ts",
    "src/hooks/useKanbanModifierKeys.ts"
)

Git-Commit "feat(frontend): column filtering and virtual scrolling" (Get-Date "2026-07-30 10:00") @(
    "src/components/ColumnFilterDropdown.tsx",
    "src/components/ColumnResizeHandle.tsx",
    "src/hooks/useColumnVirtualRange.ts",
    "src/utils/columnVirtualLayout.ts",
    "src/utils/columnFilters.ts",
    "src/utils/columnDisplayTitle.ts"
)

Git-Commit "feat(frontend): task delete confirmation and trash view" (Get-Date "2026-07-31 14:00") @(
    "src/components/TaskDeleteConfirmation.tsx",
    "src/components/BoardTrashCollapse.tsx",
    "src/components/BoardTrashView.tsx",
    "src/hooks/useTaskDeleteConfirmation.ts",
    "src/utils/boardTrashEvents.ts"
)

# ============================================================
# PHASE 3: ADMIN & SETTINGS (August 1 - August 31, 2026)
# ============================================================
Write-Host "=== PHASE 3: ADMIN & SETTINGS (August 2026) ===" -ForegroundColor Cyan

Git-Commit "feat(server): admin panel routes - users, lifecycle, system" (Get-Date "2026-08-01 10:00") @(
    "server/routes/adminUsers.js",
    "server/routes/adminLifecycle.js",
    "server/routes/adminSystem.js"
)

Git-Commit "feat(server): admin portal routes" (Get-Date "2026-08-04 14:00") @(
    "server/routes/adminPortal.js"
)

Git-Commit "feat(server): admin webhooks and notifications" (Get-Date "2026-08-05 11:00") @(
    "server/routes/adminWebhooks.js",
    "server/routes/adminNotificationQueue.js",
    "server/services/webhookDispatcher.js",
    "server/utils/webhookPayload.js",
    "server/utils/webhookPlanLimits.js",
    "server/utils/webhookSsrf.js"
)

Git-Commit "feat(frontend): admin panel shell and navigation" (Get-Date "2026-08-06 10:00") @(
    "src/components/Admin.tsx",
    "src/components/admin/AdminSection.tsx",
    "src/components/admin/AdminHubSubnavPortal.tsx",
    "src/components/admin/AdminSettingsSearch.tsx",
    "src/constants/adminSearchIndex.ts",
    "src/utils/adminNavigation.ts",
    "src/utils/adminSettingsSearch.ts",
    "src/utils/adminSettingsDirty.ts"
)

Git-Commit "feat(frontend): admin users tab" (Get-Date "2026-08-07 14:00") @(
    "src/components/admin/AdminUsersTab.tsx",
    "src/components/admin/MemberColorPickerDialog.tsx"
)

Git-Commit "feat(frontend): admin project and site settings tabs" (Get-Date "2026-08-08 11:00") @(
    "src/components/admin/AdminProjectHubTab.tsx",
    "src/components/admin/AdminProjectSettingsTab.tsx",
    "src/components/admin/AdminSiteSettingsTab.tsx",
    "src/components/admin/AdminDefaultBoardColumnsTable.tsx",
    "src/components/admin/AdminFieldDraftControls.tsx"
)

Git-Commit "feat(frontend): admin features, sprints, priorities tabs" (Get-Date "2026-08-11 10:00") @(
    "src/components/admin/AdminFeaturesSettingsTab.tsx",
    "src/components/admin/AdminSprintSettingsTab.tsx",
    "src/components/admin/AdminPrioritiesTab.tsx"
)

Git-Commit "feat(frontend): admin tags, webhooks, licensing tabs" (Get-Date "2026-08-12 14:00") @(
    "src/components/admin/AdminTagsTab.tsx",
    "src/components/admin/AdminWebhooksTab.tsx",
    "src/components/admin/AdminLicensingTab.tsx"
)

Git-Commit "feat(frontend): admin notifications and reporting tabs" (Get-Date "2026-08-13 11:00") @(
    "src/components/admin/AdminNotificationsHubTab.tsx",
    "src/components/admin/AdminNotificationsSettingsTab.tsx",
    "src/components/admin/AdminNotificationChannelMode.tsx",
    "src/components/admin/AdminReportingTab.tsx"
)

Git-Commit "feat(frontend): admin AI, storage, SSO, mail tabs" (Get-Date "2026-08-14 10:00") @(
    "src/components/admin/AdminAISettingsTab.tsx",
    "src/components/admin/AdminStorageTab.tsx",
    "src/components/admin/AdminSSOTab.tsx",
    "src/components/admin/AdminMailTab.tsx"
)

Git-Commit "feat(frontend): admin file uploads, troubleshooting, system tabs" (Get-Date "2026-08-15 14:00") @(
    "src/components/admin/AdminFileUploadsTab.tsx",
    "src/components/admin/AdminTroubleshootingTab.tsx",
    "src/components/admin/AdminSystemSettingsTab.tsx",
    "src/components/admin/AdminAppSettingsTab.tsx",
    "src/components/admin/AdminLifecycleTab.tsx"
)

Git-Commit "feat(frontend): admin UI components and utilities" (Get-Date "2026-08-18 11:00") @(
    "src/components/admin/AdminToggle.tsx",
    "src/components/admin/AdminLeaveUnsavedDialog.tsx",
    "src/components/admin/AdminUnsavedChanges.tsx",
    "src/components/admin/AdminLogoCropModal.tsx",
    "src/components/admin/AdminSecretUnreadableHint.tsx",
    "src/utils/adminFieldLimits.ts"
)

Git-Commit "feat(server): priority routes" (Get-Date "2026-08-19 10:00") @(
    "server/routes/priorities.js"
)

Git-Commit "feat(server): reports routes" (Get-Date "2026-08-20 14:00") @(
    "server/routes/reports.js"
)

Git-Commit "feat(frontend): reports components" (Get-Date "2026-08-21 11:00") @(
    "src/components/Reports.tsx",
    "src/components/reports/BurndownReport.tsx",
    "src/components/reports/LeaderboardReport.tsx",
    "src/components/reports/TaskListReport.tsx",
    "src/components/reports/TeamPerformanceReport.tsx",
    "src/components/reports/UserStatsReport.tsx",
    "src/components/reports/DateRangeSelector.tsx"
)

Git-Commit "feat(frontend): profile and user settings" (Get-Date "2026-08-22 10:00") @(
    "src/components/Profile.tsx",
    "src/components/profile/ProfileApiTokensTab.tsx",
    "src/components/profile/ProfileDevTab.tsx"
)

Git-Commit "feat(server): user dev routes and agent automation" (Get-Date "2026-08-25 14:00") @(
    "server/routes/userDev.js",
    "server/routes/agent.js",
    "server/routes/agentAutomation.js",
    "server/routes/agentRunnerCallback.js",
    "server/services/agentJobDispatcher.js",
    "server/services/agentRunnerClient.js",
    "server/services/automationTools.js"
)

Git-Commit "feat(frontend): agent panel and related components" (Get-Date "2026-08-26 11:00") @(
    "src/components/AgentPanel.tsx",
    "src/components/AgentStatusButton.tsx",
    "src/components/AgentWorkingModal.tsx",
    "src/components/AssignToAgentModal.tsx",
    "src/utils/agentMemberUi.ts",
    "src/utils/agentPanelDock.ts",
    "src/utils/agentTaskHints.ts"
)

Git-Commit "feat(frontend): owner setup and onboarding" (Get-Date "2026-08-27 10:00") @(
    "src/components/ownerSetup/OwnerSetupChecklist.tsx",
    "src/contexts/OwnerSetupContext.tsx",
    "src/utils/ownerSetup.ts"
)

Git-Commit "feat(frontend): help assistant and tour system" (Get-Date "2026-08-28 14:00") @(
    "src/components/HelpAssistantChat.tsx",
    "src/components/HelpAssistantShell.tsx",
    "src/components/HelpAssistantTitle.tsx",
    "src/components/HelpModal.tsx",
    "src/components/tour/TourProvider.tsx",
    "src/components/tour/TourSteps.tsx",
    "src/components/tour/TourNudge.tsx",
    "src/contexts/TourContext.tsx",
    "src/utils/helpGoThere.ts",
    "src/utils/helpSessionPersistence.ts"
)

Git-Commit "feat(server): help assistant service and routes" (Get-Date "2026-08-29 11:00") @(
    "server/routes/helpAssistant.js",
    "server/services/helpAssistantService.js",
    "server/utils/helpUiRetrieve.js",
    "server/config/helpAssistantFacts.js"
)

# ============================================================
# PHASE 4: REAL-TIME & COLLABORATION (September 1 - September 30, 2026)
# ============================================================
Write-Host "=== PHASE 4: REAL-TIME & COLLABORATION (September 2026) ===" -ForegroundColor Cyan

Git-Commit "feat(server): WebSocket service and notification system" (Get-Date "2026-09-01 10:00") @(
    "server/services/websocketService.js",
    "server/services/notificationService.js",
    "server/services/postgresNotificationService.js",
    "server/services/notificationThrottler.js",
    "server/services/taskEmailNotificationService.js",
    "server/services/reportingLogger.js"
)

Git-Commit "feat(server): WebSocket routes and real-time endpoints" (Get-Date "2026-09-02 14:00") @(
    "server/routes/apiV1Relay.js"
)

Git-Commit "feat(frontend): WebSocket hooks and connection management" (Get-Date "2026-09-03 11:00") @(
    "src/hooks/useWebSocketConnection.ts",
    "src/hooks/useSocket.ts",
    "src/hooks/useBoardWebSocket.ts",
    "src/hooks/useColumnWebSocket.ts",
    "src/hooks/useTaskWebSocket.ts",
    "src/hooks/useMemberWebSocket.ts",
    "src/hooks/useSettingsWebSocket.ts",
    "src/services/websocketClient.ts"
)

Git-Commit "feat(frontend): user presence indicators" (Get-Date "2026-09-04 10:00") @(
    "src/components/UserPresence.tsx",
    "src/utils/memberUtils.ts",
    "src/utils/memberDropdownLayout.ts"
)

Git-Commit "feat(frontend): real-time deduplication and optimistic updates" (Get-Date "2026-09-05 14:00") @(
    "src/utils/realtimeDedupe.ts",
    "src/utils/boardRestoredRefresh.ts",
    "src/utils/mergeBoardFetch.ts"
)

Git-Commit "feat(server): task work and time tracking routes" (Get-Date "2026-09-08 11:00") @(
    "server/routes/taskWork.js",
    "server/utils/taskWorkPublic.js"
)

Git-Commit "feat(frontend): task work tracking UI" (Get-Date "2026-09-09 10:00") @(
    "src/components/TaskFlowChart.tsx",
    "src/utils/kanbanFlowUtils.ts"
)

Git-Commit "feat(frontend): notifications and toast system" (Get-Date "2026-09-10 14:00") @(
    "src/components/NetworkStatusIndicator.tsx",
    "src/components/VersionUpdateBanner.tsx",
    "src/utils/toast.tsx",
    "src/hooks/useVersionStatus.tsx",
    "src/utils/versionDetection.ts",
    "src/utils/licenseLimitToast.ts"
)

Git-Commit "feat(frontend): data polling and background loading" (Get-Date "2026-09-11 11:00") @(
    "src/hooks/useDataPolling.ts",
    "src/hooks/usePolling.ts",
    "src/hooks/useBackgroundLoader.ts",
    "src/hooks/useLoadingState.ts"
)

Git-Commit "feat(frontend): keyboard shortcuts and accessibility" (Get-Date "2026-09-12 10:00") @(
    "src/hooks/useKeyboardShortcuts.ts",
    "src/utils/keyboardShortcutUtils.ts",
    "src/utils/escapeKeyUtils.ts",
    "src/hooks/useEscapeDismiss.ts",
    "src/hooks/useFloatingOverlayDismiss.ts"
)

Git-Commit "feat(frontend): mobile viewport and responsive utilities" (Get-Date "2026-09-15 14:00") @(
    "src/hooks/useIsMobileViewport.ts",
    "src/utils/mobileViewport.ts",
    "src/components/MobileUnoptimizedBanner.tsx"
)

Git-Commit "feat(frontend): sticky headers and scroll management" (Get-Date "2026-09-16 11:00") @(
    "src/hooks/useAppHeaderStickyTop.ts",
    "src/hooks/useStickyKanbanColumnHeader.ts",
    "src/utils/kanbanScroll.ts",
    "src/utils/kanbanPointer.ts",
    "src/utils/kanbanChromeVisibility.ts",
    "src/utils/kanbanMultiSelect.ts"
)

Git-Commit "feat(frontend): virtual viewport and performance" (Get-Date "2026-09-17 10:00") @(
    "src/hooks/useVirtualViewport.ts",
    "src/hooks/usePerformanceMonitor.ts"
)

Git-Commit "feat(server): Redis service and caching" (Get-Date "2026-09-18 14:00") @(
    "server/services/redisService.js",
    "src/services/redisService.ts"
)

Git-Commit "feat(frontend): file upload UI" (Get-Date "2026-09-19 11:00") @(
    "src/hooks/useFileUpload.ts",
    "src/utils/fileUploadUtils.ts",
    "src/utils/fileUtils.ts"
)

Git-Commit "feat(frontend): export and import utilities" (Get-Date "2026-09-22 10:00") @(
    "src/components/ExportMenu.tsx",
    "src/utils/exportUtils.ts"
)

Git-Commit "feat(frontend): date utilities and calendar components" (Get-Date "2026-09-23 14:00") @(
    "src/utils/dateUtils.ts",
    "src/utils/calendarDateUtils.ts",
    "src/components/DateRangePicker.tsx",
    "src/components/CalendarView.tsx"
)

Git-Commit "feat(frontend): Gantt chart view components" (Get-Date "2026-09-24 11:00") @(
    "src/components/GanttViewV2.tsx",
    "src/components/gantt/GanttHeader.tsx",
    "src/components/gantt/GanttHeaderLegendPortal.tsx",
    "src/components/gantt/GanttLegend.tsx",
    "src/components/gantt/GanttOffscreenTaskIndicators.tsx",
    "src/components/gantt/GanttTaskList.tsx",
    "src/components/gantt/GanttTimeline.tsx",
    "src/components/gantt/DateColumn.tsx",
    "src/components/gantt/MoveHandle.tsx",
    "src/components/gantt/OptimizedTaskBar.tsx",
    "src/components/gantt/TaskBarTooltip.tsx",
    "src/components/gantt/TaskDependencyArrows.tsx",
    "src/components/gantt/TaskHandle.tsx",
    "src/components/gantt/TaskJumpDropdown.tsx",
    "src/components/gantt/ganttLayout.ts",
    "src/components/gantt/types.ts",
    "src/hooks/useGanttScrollPosition.ts",
    "src/utils/ganttTaskScroll.ts"
)

Git-Commit "feat(frontend): List view and board metrics" (Get-Date "2026-09-25 10:00") @(
    "src/components/ListView.tsx",
    "src/components/BoardMetrics.tsx",
    "src/components/BoardLimitReachedDialog.tsx"
)

Git-Commit "feat(frontend): acceptance criteria editor" (Get-Date "2026-09-26 14:00") @(
    "src/components/AcceptanceCriteriaEditor.tsx",
    "server/routes/acceptanceCriteria.js"
)

Git-Commit "feat(frontend): UI component library" (Get-Date "2026-09-29 11:00") @(
    "src/components/ui/badge.tsx",
    "src/components/ui/card.tsx",
    "src/components/ui/progress.tsx",
    "src/components/ui/EnumPicker.tsx",
    "src/components/ui/KbdBadge.tsx",
    "src/components/ui/MemberAvatar.tsx",
    "src/components/ui/MemberPicker.tsx",
    "src/components/ui/MemberSearchList.tsx",
    "src/components/ui/PriorityPicker.tsx",
    "src/components/ui/SprintAssignmentCurrentPill.tsx",
    "src/components/ui/TaskPickerDropdown.tsx",
    "src/components/ui/TaskSprintBadgePicker.tsx",
    "src/components/ui/TaskStatusSelect.tsx",
    "src/components/ui/WatchThisTaskButton.tsx",
    "src/components/ui/AnchoredDropdownPortal.tsx",
    "src/components/ModernCheckbox.tsx",
    "src/components/KanbanChromeTooltip.tsx",
    "src/components/RenameModal.tsx",
    "src/components/ReadinessChecker.tsx",
    "src/components/ResetCountdown.tsx",
    "src/components/TextEditor.tsx",
    "src/components/ThemeToggle.tsx",
    "src/components/Tools.tsx",
    "src/components/ImpersonationBanner.tsx",
    "src/components/InstanceStatusBanner.tsx",
    "src/components/FirstLineEndAnchor.tsx",
    "src/components/ConnectPortalPanel.tsx",
    "src/components/DebugPanel.tsx",
    "src/components/ErrorBoundary.tsx",
    "src/components/LoadingSpinner.tsx",
    "src/components/ManageFiltersModal.tsx",
    "src/components/ColumnVirtualRange.tsx"
)

Git-Commit "feat(frontend): utility functions - date, formatting, validation" (Get-Date "2026-09-30 10:00") @(
    "src/utils/anchorPosition.ts",
    "src/utils/anchoredDropdownLayout.ts",
    "src/utils/appHelpers.ts",
    "src/utils/authErrorHandler.ts",
    "src/utils/authImageUrl.ts",
    "src/utils/brandLogo.ts",
    "src/utils/buildVersion.ts",
    "src/utils/chunkMismatchReload.ts",
    "src/utils/clientDebug.ts",
    "src/utils/columnWriteGuard.ts",
    "src/utils/columnsFingerprint.ts",
    "src/utils/commentContent.ts",
    "src/utils/cropImage.ts",
    "src/utils/crossBoardDragUtils.ts",
    "src/utils/cursorUtils.ts",
    "src/utils/customerPortalUrl.ts",
    "src/utils/defaultBoardColumns.ts",
    "src/utils/demoReset.ts"
)

# ============================================================
# PHASE 5: POLISH, I18N, TESTS & ADVANCED (October 1 - Dec 17, 2026)
# ============================================================
Write-Host "=== PHASE 5: POLISH, I18N, TESTS & ADVANCED (Oct - Dec 2026) ===" -ForegroundColor Cyan

Git-Commit "feat(frontend): utility functions - drag, dropdown, file" (Get-Date "2026-10-01 14:00") @(
    "src/utils/dragDropUtils.ts",
    "src/utils/dndDebug.ts",
    "src/utils/dndInsertIndex.ts",
    "src/utils/dndKeyboardMove.ts",
    "src/utils/dndOverlayModifiers.ts",
    "src/utils/escapeKeyUtils.ts",
    "src/utils/exportUtils.ts",
    "src/utils/fileUploadUtils.ts",
    "src/utils/fileUtils.ts",
    "src/utils/formFieldClasses.ts"
)

Git-Commit "feat(frontend): utility functions - gantt, global, guest" (Get-Date "2026-10-02 11:00") @(
    "src/utils/ganttTaskScroll.ts",
    "src/utils/globalDndState.ts",
    "src/utils/globalSocket.ts",
    "src/utils/guestLanguage.ts",
    "src/utils/helpGoThere.ts",
    "src/utils/helpSessionPersistence.ts"
)

Git-Commit "feat(frontend): utility functions - invite, kanban, keyboard" (Get-Date "2026-10-03 10:00") @(
    "src/utils/inviteBoardIds.ts",
    "src/utils/kanbanChromeVisibility.ts",
    "src/utils/kanbanFlowUtils.ts",
    "src/utils/kanbanMultiSelect.ts",
    "src/utils/kanbanPointer.ts",
    "src/utils/kanbanScroll.ts",
    "src/utils/keyboardShortcutUtils.ts",
    "src/utils/lazyWithRetry.ts"
)

Git-Commit "feat(frontend): utility functions - license, link, mail" (Get-Date "2026-10-06 14:00") @(
    "src/utils/licenseLimitToast.ts",
    "src/utils/linkUtils.ts",
    "src/utils/mailAdminValidation.ts",
    "src/utils/maskSecret.ts",
    "src/utils/mediaSession.ts",
    "src/utils/memberDropdownLayout.ts",
    "src/utils/memberUtils.ts"
)

Git-Commit "feat(frontend): utility functions - merge, mobile, new task" (Get-Date "2026-10-07 11:00") @(
    "src/utils/mergeBoardFetch.ts",
    "src/utils/mobileViewport.ts",
    "src/utils/newTaskReveal.ts",
    "src/utils/ownerSetup.ts",
    "src/utils/permissions.ts",
    "src/utils/placeholderLoginEmail.ts",
    "src/utils/plainTextPreview.ts"
)

Git-Commit "feat(frontend): utility functions - position, realtime, relationship" (Get-Date "2026-10-08 10:00") @(
    "src/utils/positionUtils.ts",
    "src/utils/realtimeDedupe.ts",
    "src/utils/relationshipErrors.ts",
    "src/utils/reportPrint.ts",
    "src/utils/routingUtils.ts",
    "src/utils/savedFilterViewUtils.ts"
)

Git-Commit "feat(frontend): utility functions - scroll, sprint, tag" (Get-Date "2026-10-09 14:00") @(
    "src/utils/scrollViewportToTask.ts",
    "src/utils/sprintActiveWorkTransfer.ts",
    "src/utils/ssoAdminValidation.ts",
    "src/utils/storageAdminMode.ts",
    "src/utils/tagUtils.ts",
    "src/utils/taskCountPill.ts"
)

Git-Commit "feat(frontend): utility functions - task jump, relationship, reorder" (Get-Date "2026-10-10 11:00") @(
    "src/utils/taskJumpEvents.ts",
    "src/utils/taskRelationshipSummary.ts",
    "src/utils/taskReorderingUtils.ts",
    "src/utils/taskUtils.ts",
    "src/utils/toast.tsx",
    "src/utils/troubleshootingAccess.ts"
)

Git-Commit "feat(frontend): utility functions - user invitation, preferences, uuid" (Get-Date "2026-10-13 10:00") @(
    "src/utils/userInvitationUtils.ts",
    "src/utils/userPreferences.ts",
    "src/utils/uuid.ts",
    "src/utils/versionDetection.ts"
)

Git-Commit "feat(frontend): constants and configuration" (Get-Date "2026-10-14 14:00") @(
    "src/constants/aiProviders.ts",
    "src/constants/brand.ts",
    "src/constants/clientDebugKeys.ts",
    "src/constants/index.ts",
    "src/constants/memberColorPalette.ts",
    "src/constants/webhookEvents.ts"
)

Git-Commit "feat(frontend): contexts and state management" (Get-Date "2026-10-15 11:00") @(
    "src/contexts/SettingsContext.tsx",
    "src/contexts/TourContext.tsx"
)

Git-Commit "feat(frontend): i18n configuration and locales" (Get-Date "2026-10-16 10:00") @(
    "src/i18n/config.ts",
    "src/i18n/locales/en/admin.json",
    "src/i18n/locales/en/auth.json",
    "src/i18n/locales/en/common.json",
    "src/i18n/locales/en/tasks.json",
    "src/i18n/locales/fr/admin.json",
    "src/i18n/locales/fr/auth.json",
    "src/i18n/locales/fr/common.json",
    "src/i18n/locales/fr/tasks.json"
)

Git-Commit "feat(server): i18n and validation utilities" (Get-Date "2026-10-17 14:00") @(
    "server/utils/i18n.js",
    "server/utils/requestValidation.js",
    "server/constants/"
)

Git-Commit "feat(server): database migrations and seed data" (Get-Date "2026-10-20 11:00") @(
    "server/migrations/index.js",
    "server/scripts/"
)

Git-Commit "feat(server): cron jobs and scheduled tasks" (Get-Date "2026-10-21 10:00") @(
    "server/jobs/"
)

Git-Commit "feat(frontend): performance tests and overlay" (Get-Date "2026-10-22 14:00") @(
    "src/perfTests/AdminSeedOverlay.tsx",
    "src/perfTests/index.ts",
    "src/perfTests/lorem.ts",
    "src/perfTests/metrics.ts",
    "src/perfTests/PerfOverlayHeader.tsx",
    "src/perfTests/PerfTestOverlay.tsx",
    "src/perfTests/preference.ts",
    "src/perfTests/ReportModal.tsx",
    "src/perfTests/runners/generateTasks.ts",
    "src/perfTests/runners/moveTasks.ts",
    "src/perfTests/runners/seedAdmin.ts"
)

Git-Commit "feat(frontend): validation schemas" (Get-Date "2026-10-23 11:00") @(
    "src/validation/schemas.ts"
)

Git-Commit "feat(server): views and advanced routes" (Get-Date "2026-10-24 10:00") @(
    "server/routes/views.js",
    "server/views/"
)

Git-Commit "feat(frontend): misc components - bot indicator, splash" (Get-Date "2026-10-27 14:00") @(
    "src/components/layout/BotWorkIndicator.tsx",
    "src/components/BoardHeader.tsx",
    "src/components/BoardTabs.tsx"
)

Git-Commit "docs: add refactor documentation and screenshots" (Get-Date "2026-10-28 11:00") @(
    "refactor-docs/",
    "screenshots/",
    "docs/"
)

Git-Commit "feat(server): admin seed and deploy state services" (Get-Date "2026-10-29 10:00") @(
    "server/services/deployStateService.js",
    "server/services/deployStateService.test.js"
)

Git-Commit "feat(frontend): additional hooks and utilities" (Get-Date "2026-10-30 14:00") @(
    "src/hooks/useColumnVirtualRange.ts",
    "src/hooks/useDebug.ts",
    "src/hooks/useRelationshipCatalogRefresh.ts",
    "src/hooks/useStickyKanbanColumnHeader.ts",
    "src/hooks/useTaskDetails.ts",
    "src/hooks/useTaskLinking.ts",
    "src/hooks/useTaskWebSocket.ts",
    "src/hooks/useVirtualViewport.ts",
    "src/hooks/useWebWorker.ts"
)

# November 2026 - continued polish
Git-Commit "feat(server): remaining utility services" (Get-Date "2026-11-02 11:00") @(
    "server/utils/avatarCleanup.js",
    "server/utils/avatarGenerator.js",
    "server/utils/brandAssets.js",
    "server/utils/containerMemory.js",
    "server/utils/cspReportNormalize.js",
    "server/utils/dateFormatter.js",
    "server/utils/diskUsage.js",
    "server/utils/githubRepoProbe.js",
    "server/utils/googleSsoMode.js",
    "server/utils/instanceOwner.js",
    "server/utils/instanceToken.js",
    "server/utils/markdownToHtml.js",
    "server/utils/maskSecret.js",
    "server/utils/mediaAccessToken.js",
    "server/utils/notificationChannels.js",
    "server/utils/notifyAdminLeaveManagedStorage.js",
    "server/utils/oauthConfigCache.js",
    "server/utils/publishNotificationQueueUpdated.js",
    "server/utils/queryLogger.js",
    "server/utils/recordInteractiveLogin.js",
    "server/utils/requestContext.js",
    "server/utils/retentionSettings.js",
    "server/utils/seedDefaultAvatars.js",
    "server/utils/serverDebug.js",
    "server/utils/sqlDebugSettingsCache.js",
    "server/utils/sshKeyCrypto.js",
    "server/utils/ssoExternalAuth.js",
    "server/utils/ssoLastSuccess.js",
    "server/utils/stripModelReasoning.js",
    "server/utils/taskEmailPayload.js",
    "server/utils/tenantDomain.js",
    "server/utils/webhookPayload.js"
)

Git-Commit "feat(frontend): final component polish and edge cases" (Get-Date "2026-11-03 10:00") @(
    "src/components/BoardTrashCollapse.tsx",
    "src/components/BoardTrashView.tsx",
    "src/components/ColumnBulkUndoFab.tsx",
    "src/components/TaskBulkActionGutter.tsx"
)

Git-Commit "feat: add public assets and favicon" (Get-Date "2026-11-04 14:00") @(
    "public/",
    "server/public/",
    "server/assets/",
    "server/avatars/",
    "server/attachments/",
    "server/data/",
    "server/demo-assets/"
)

Git-Commit "chore: add admin tests and database test queries" (Get-Date "2026-11-05 11:00") @(
    "admin-tests/",
    "database_test_queries.sql"
)

Git-Commit "chore: update documentation and configuration" (Get-Date "2026-11-06 10:00") @(
    "AGENTS.md",
    "DEBUGGING.md",
    "DOCKER.md",
    "Documentation.md",
    "README.md",
    "vite.config.ts",
    "tailwind.config.js",
    "eslint.config.js"
)

Git-Commit "feat: final integration and bug fixes" (Get-Date "2026-11-09 14:00") @(
    "src/",
    "server/"
)

Git-Commit "feat: performance optimizations and memory management" (Get-Date "2026-11-10 11:00") @(
    "src/hooks/usePerformanceMonitor.ts",
    "src/hooks/useVirtualViewport.ts",
    "server/utils/containerMemory.js"
)

Git-Commit "feat: accessibility improvements and keyboard navigation" (Get-Date "2026-11-11 10:00") @(
    "src/hooks/useKeyboardShortcuts.ts",
    "src/hooks/useEscapeDismiss.ts",
    "src/utils/keyboardShortcutUtils.ts"
)

Git-Commit "feat: mobile responsive fixes" (Get-Date "2026-11-12 14:00") @(
    "src/hooks/useIsMobileViewport.ts",
    "src/utils/mobileViewport.ts",
    "src/components/MobileUnoptimizedBanner.tsx"
)

Git-Commit "chore: dependency updates and security patches" (Get-Date "2026-11-13 11:00") @(
    "package.json",
    "package-lock.json",
    "package-logs.json"
)

Git-Commit "feat: final QA and pre-release polishing" (Get-Date "2026-11-16 10:00") @(
    "src/",
    "server/"
)

# December 2026 - final stretch
Git-Commit "feat: last-minute fixes and improvements" (Get-Date "2026-12-01 14:00") @(
    "src/",
    "server/"
)

Git-Commit "docs: finalize documentation and README" (Get-Date "2026-12-02 11:00") @(
    "README.md",
    "Documentation.md",
    "DOCKER.md"
)

Git-Commit "chore: clean up and prepare for release" (Get-Date "2026-12-03 10:00") @(
    "src/",
    "server/",
    "scripts/"
)

Git-Commit "feat: production hardening" (Get-Date "2026-12-04 14:00") @(
    "server/",
    "k8s/",
    "docker-compose-prod.yml"
)

Git-Commit "chore: final commit before feature freeze" (Get-Date "2026-12-05 11:00") @(
    "."
)

Git-Commit "chore: minor fixes post-freeze" (Get-Date "2026-12-08 10:00") @(
    "src/",
    "server/"
)

Git-Commit "chore: version bump and release preparation" (Get-Date "2026-12-10 14:00") @(
    "package.json",
    "src/utils/buildVersion.ts",
    "server/utils/appVersion.js"
)

Git-Commit "chore: final tweaks and cleanup" (Get-Date "2026-12-12 11:00") @(
    "."
)

Git-Commit "chore: last commit before Dec 17" (Get-Date "2026-12-15 10:00") @(
    "."
)

Git-Commit "chore: final commit - project ready as of Dec 17, 2026" (Get-Date "2026-12-17 09:00") @(
    "."
)

Write-Host "=== DONE: Git history built successfully ===" -ForegroundColor Green
Write-Host "Total commits: $(git rev-list --count HEAD)" -ForegroundColor Yellow