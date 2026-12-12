.class public Ldef/bcn;
.super Landroid/os/AsyncTask;
.source "PathConvertTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bcn$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;"
    }
.end annotation


# instance fields
.field private cFk:Ldef/bcn$a;

.field private cFl:Ldef/bcm;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldef/bcn$a;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bcn$a;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 42
    new-instance v0, Ldef/bdq;

    invoke-direct {v0, p1}, Ldef/bdq;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bcn;->mDialog:Landroid/app/Dialog;

    .line 43
    iput-object p2, p0, Ldef/bcn;->cFk:Ldef/bcn$a;

    .line 45
    new-instance p1, Ldef/bcm;

    invoke-direct {p1, p3, p4, p5}, Ldef/bcm;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;)V

    iput-object p1, p0, Ldef/bcn;->cFl:Ldef/bcm;

    return-void
.end method


# virtual methods
.method protected c(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/bcn;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Ldef/bcn;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 64
    :cond_0
    iget-object v0, p0, Ldef/bcn;->cFk:Ldef/bcn$a;

    invoke-interface {v0, p1}, Ldef/bcn$a;->d(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 29
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/bcn;->h([Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object p1

    return-object p1
.end method

.method protected varargs h([Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;
    .locals 2

    .line 56
    iget-object v0, p0, Ldef/bcn;->cFl:Ldef/bcm;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ldef/bcm;->hx(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p0, p1}, Ldef/bcn;->c(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/bcn;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    iget-object v0, p0, Ldef/bcn;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
