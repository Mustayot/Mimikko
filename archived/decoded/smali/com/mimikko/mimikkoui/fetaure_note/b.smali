.class public Lcom/mimikko/mimikkoui/fetaure_note/b;
.super Ljava/lang/Object;
.source "NoteListPlugin.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/d;


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteListPlugin"

.field private static final cfh:Ljava/lang/String; = "fragment_note_list"


# instance fields
.field private cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

.field protected cfj:Z

.field private cfk:Z

.field private mActivity:Landroid/app/Activity;

.field private mContainer:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfk:Z

    const-string v1, "NoteListPlugin"

    const-string v2, " init"

    .line 31
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    .line 33
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$l;->layout_note_list_container:I

    invoke-virtual {p1, v1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mContainer:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public aZ(F)V
    .locals 3

    .line 79
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/b;->agF()V

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfj:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const-string v0, "NoteListPlugin"

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDrawSlide slideOffset="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 82
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfj:Z

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->aoM()V

    :cond_0
    return-void
.end method

.method public agF()V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-nez v0, :cond_0

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v1, "fragment_note_list"

    .line 40
    invoke-virtual {v0, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    :cond_0
    return-void
.end method

.method public agG()V
    .locals 3

    const-string v0, "NoteListPlugin"

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NoteListPlugin onShow mNoteListFragment="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/b;->agF()V

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfk:Z

    .line 55
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-eqz v1, :cond_0

    .line 56
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->setUserVisibleHint(Z)V

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-static {v0, v1}, Ldef/axs;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)Z

    :cond_0
    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mContainer:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public kR()Z
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->kR()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onHide()V
    .locals 3

    const-string v0, "NoteListPlugin"

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onHide mNoteListFragment="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfk:Z

    .line 65
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 66
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfj:Z

    .line 67
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-eqz v1, :cond_0

    .line 68
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->aoJ()V

    .line 69
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mContainer:Landroid/view/ViewGroup;

    invoke-static {v1}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 70
    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->setUserVisibleHint(Z)V

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Ldef/axs;->w(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 3

    const-string v0, "NoteListPlugin"

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume mNoteListFragment="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfk:Z

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->cfi:Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->setUserVisibleHint(Z)V

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/b;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Ldef/axs;->v(Landroid/app/Activity;)Z

    :cond_1
    return-void
.end method
