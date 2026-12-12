.class public Ldef/bcj;
.super Landroid/os/AsyncTask;
.source "MediaReadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bcj$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;",
        "Ljava/lang/Void;",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
        ">;>;"
    }
.end annotation


# instance fields
.field private cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEl:Z

.field private cFb:I

.field private cFc:Ldef/bcj$a;

.field private cFd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cFe:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cFg:Landroid/app/Dialog;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILdef/bcj$a;Ljava/util/List;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ldef/bcj$a;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 64
    iput-object p1, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    .line 65
    iput p2, p0, Ldef/bcj;->cFb:I

    .line 66
    iput-object p3, p0, Ldef/bcj;->cFc:Ldef/bcj$a;

    .line 67
    iput-object p4, p0, Ldef/bcj;->cFd:Ljava/util/List;

    .line 69
    iput-object p5, p0, Ldef/bcj;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 70
    iput-object p6, p0, Ldef/bcj;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 71
    iput-object p7, p0, Ldef/bcj;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 72
    iput-boolean p8, p0, Ldef/bcj;->cEl:Z

    .line 74
    new-instance p2, Ldef/bdq;

    invoke-direct {p2, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILdef/bcj$a;Ljava/util/List;Ljava/util/List;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ldef/bcj$a;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    .line 79
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 80
    iput-object p1, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    .line 81
    iput p2, p0, Ldef/bcj;->cFb:I

    .line 82
    iput-object p3, p0, Ldef/bcj;->cFc:Ldef/bcj$a;

    .line 83
    iput-object p4, p0, Ldef/bcj;->cFd:Ljava/util/List;

    .line 84
    iput-object p5, p0, Ldef/bcj;->cFe:Ljava/util/List;

    .line 86
    iput-object p6, p0, Ldef/bcj;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 87
    iput-object p7, p0, Ldef/bcj;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 88
    iput-object p8, p0, Ldef/bcj;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 89
    iput-boolean p9, p0, Ldef/bcj;->cEl:Z

    .line 91
    new-instance p2, Ldef/bdq;

    invoke-direct {p2, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method protected final varargs a([Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 115
    new-instance v7, Ldef/bcl;

    iget-object v1, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    iget-object v2, p0, Ldef/bcj;->cFe:Ljava/util/List;

    iget-object v3, p0, Ldef/bcj;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v4, p0, Ldef/bcj;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-object v5, p0, Ldef/bcj;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    iget-boolean v6, p0, Ldef/bcj;->cEl:Z

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ldef/bcl;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Z)V

    .line 122
    iget v0, p0, Ldef/bcj;->cFb:I

    packed-switch v0, :pswitch_data_0

    .line 133
    invoke-virtual {v7}, Ldef/bcl;->aqL()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    .line 128
    :pswitch_0
    invoke-virtual {v7}, Ldef/bcl;->aqK()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    .line 124
    :pswitch_1
    invoke-virtual {v7}, Ldef/bcl;->aqJ()Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    .line 138
    aget-object p1, p1, v1

    if-eqz p1, :cond_2

    .line 139
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 140
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v2

    .line 141
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    const/4 v4, 0x0

    .line 142
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 143
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 144
    invoke-virtual {v3, v5}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    .line 145
    invoke-virtual {v5, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    .line 146
    iget-object v6, p0, Ldef/bcj;->cFd:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 36
    check-cast p1, [Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ldef/bcj;->a([Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 1

    .line 157
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 159
    iget-object v0, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ldef/bcj;->z(Ljava/util/ArrayList;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method protected z(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;",
            ">;)V"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Ldef/bcj;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Ldef/bcj;->cFg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 108
    :cond_0
    iget-object v0, p0, Ldef/bcj;->cFc:Ldef/bcj$a;

    invoke-interface {v0, p1}, Ldef/bcj$a;->A(Ljava/util/ArrayList;)V

    return-void
.end method
