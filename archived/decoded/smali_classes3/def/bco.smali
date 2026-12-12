.class public Ldef/bco;
.super Landroid/os/AsyncTask;
.source "ThumbnailBuildTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bco$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;>;"
    }
.end annotation


# instance fields
.field private cDV:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field private cFm:Ldef/bco$a;

.field private cFn:Ldef/bcp;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;Ldef/bco$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;",
            "Ldef/bco$a;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 39
    iput-object p2, p0, Ldef/bco;->cDV:Ljava/util/ArrayList;

    .line 40
    iput-object p3, p0, Ldef/bco;->cFm:Ldef/bco$a;

    .line 42
    new-instance p2, Ldef/bdq;

    invoke-direct {p2, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldef/bco;->mDialog:Landroid/app/Dialog;

    .line 43
    new-instance p2, Ldef/bcp;

    invoke-direct {p2, p1}, Ldef/bcp;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldef/bco;->cFn:Ldef/bcp;

    return-void
.end method


# virtual methods
.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 30
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ldef/bco;->e([Ljava/lang/Void;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method protected varargs e([Ljava/lang/Void;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object p1, p0, Ldef/bco;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 55
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 58
    iget-object v1, p0, Ldef/bco;->cFn:Ldef/bcp;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/bcp;->hy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 60
    iget-object v1, p0, Ldef/bco;->cFn:Ldef/bcp;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/bcp;->hz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 62
    :cond_1
    :goto_1
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->ho(Ljava/lang/String;)V

    goto :goto_0

    .line 64
    :cond_2
    iget-object p1, p0, Ldef/bco;->cDV:Ljava/util/ArrayList;

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 30
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ldef/bco;->z(Ljava/util/ArrayList;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 48
    iget-object v0, p0, Ldef/bco;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    iget-object v0, p0, Ldef/bco;->mDialog:Landroid/app/Dialog;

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
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Ldef/bco;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Ldef/bco;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 71
    :cond_0
    iget-object v0, p0, Ldef/bco;->cFm:Ldef/bco$a;

    invoke-interface {v0, p1}, Ldef/bco$a;->onThumbnailCallback(Ljava/util/ArrayList;)V

    return-void
.end method
