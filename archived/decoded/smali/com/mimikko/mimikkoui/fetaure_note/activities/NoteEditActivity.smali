.class public Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;
.super Lcom/mimikko/mimikkoui/note/base/BaseActivity;
.source "NoteEditActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteEditActivity"

.field private static final cfl:Ljava/lang/String; = "NoteEditor"


# instance fields
.field private cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected abY()V
    .locals 4

    .line 42
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 43
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "NoteEditor"

    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 45
    instance-of v1, v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    if-eqz v1, :cond_0

    .line 46
    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    goto :goto_0

    .line 48
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    .line 50
    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$i;->fl_base_container:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    const-string v3, "NoteEditor"

    .line 51
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    :goto_0
    return-void
.end method

.method protected aca()V
    .locals 0

    return-void
.end method

.method public finish()V
    .locals 2
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x15
    .end annotation

    .line 74
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    .line 75
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->setExcludeFromRecents(Z)V

    .line 77
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->finish()V

    const/4 v0, 0x0

    .line 78
    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$a;->note_close_exit:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->overridePendingTransition(II)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 37
    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$l;->activity_base_fragment:I

    return v0
.end method

.method public onBackPressed()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->cfm:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->onBackPressed()V

    goto :goto_0

    .line 67
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$a;->note_open_enter:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->overridePendingTransition(II)V

    .line 32
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 83
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->onDestroy()V

    return-void
.end method

.method public setExcludeFromRecents(Z)V
    .locals 5
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x15
    .end annotation

    .line 89
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->getTaskId()I

    move-result v0

    const-string v1, "activity"

    .line 90
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/fetaure_note/activities/NoteEditActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_0

    return-void

    .line 94
    :cond_0
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object v1

    .line 95
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$AppTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 97
    :try_start_1
    invoke-virtual {v2}, Landroid/app/ActivityManager$AppTask;->getTaskInfo()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v3

    iget v3, v3, Landroid/app/ActivityManager$RecentTaskInfo;->id:I

    if-ne v3, v0, :cond_1

    .line 98
    invoke-virtual {v2, p1}, Landroid/app/ActivityManager$AppTask;->setExcludeFromRecents(Z)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_2
    const-string v3, "NoteEditActivity"

    const-string v4, "setExcludeFromRecents RuntimeException:\n"

    .line 101
    invoke-static {v3, v4, v2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    const-string v0, "NoteEditActivity"

    const-string v1, "setExcludeFromRecents error"

    .line 105
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method
