.class Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "NoteListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$1;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$1;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    return-void
.end method
