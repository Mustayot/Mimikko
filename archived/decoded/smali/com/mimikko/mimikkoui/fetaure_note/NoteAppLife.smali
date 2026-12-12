.class public Lcom/mimikko/mimikkoui/fetaure_note/NoteAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "NoteAppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteAppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 3

    .line 17
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    .line 19
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/NoteAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/bhh;->fv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "NoteAppLife"

    const-string v1, " NoteAppLife onCreate "

    .line 20
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 21
    sput-boolean v0, Ldef/bas;->cyJ:Z

    .line 22
    sput-boolean v0, Ldef/bas;->cyK:Z

    .line 23
    sget-boolean v1, Ldef/bgp;->cST:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-static {}, Ldef/bjm;->avn()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    sput-boolean v1, Ldef/bas;->cyi:Z

    .line 24
    sget-boolean v1, Ldef/bgp;->cST:Z

    if-eqz v1, :cond_2

    sget-boolean v1, Ldef/ath;->bJw:Z

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    sput-boolean v0, Ldef/bas;->cyL:Z

    .line 25
    sput-boolean v2, Ldef/bas;->cyj:Z

    const-string v0, "NoteAppLife"

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " isTestNoteHtml = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Ldef/bas;->cyL:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Ldef/ath;->bJw:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/fetaure_note/NoteAppLife;->aX:Landroid/app/Application;

    invoke-virtual {v0, v1}, Ldef/bat;->init(Landroid/content/Context;)V

    :cond_3
    return-void
.end method
