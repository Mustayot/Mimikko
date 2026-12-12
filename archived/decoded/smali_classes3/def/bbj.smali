.class public abstract Ldef/bbj;
.super Ljava/lang/Object;
.source "BasicAlbumWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Returner:",
        "Ldef/bbj;",
        "Result:",
        "Ljava/lang/Object;",
        "Cancel:",
        "Ljava/lang/Object;",
        "Checked:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "TResult;>;"
        }
    .end annotation
.end field

.field cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "TCancel;>;"
        }
    .end annotation
.end field

.field cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field cEc:Ljava/lang/Object;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TChecked;"
        }
    .end annotation
.end field

.field cEd:Ljava/lang/Object;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TChecked;"
        }
    .end annotation
.end field

.field final mContext:Landroid/content/Context;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field mRequestCode:I

.field final o:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x112c

    .line 38
    iput v0, p0, Ldef/bbj;->mRequestCode:I

    .line 47
    iput-object p1, p0, Ldef/bbj;->o:Ljava/lang/Object;

    .line 48
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->aM(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bbj;->mContext:Landroid/content/Context;

    .line 49
    iget-object p1, p0, Ldef/bbj;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->fj(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    move-result-object p1

    iput-object p1, p0, Ldef/bbj;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    return-void
.end method


# virtual methods
.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbj;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "TResult;>;)TReturner;"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Ldef/bbj;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;)Ldef/bbj;
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;",
            ")TReturner;"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Ldef/bbj;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    return-object p0
.end method

.method public final hp(Ljava/lang/String;)Ldef/bbj;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TReturner;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Ldef/bbj;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->hr(Ljava/lang/String;)V

    return-object p0
.end method

.method public m(Landroid/content/Intent;)V
    .locals 2

    .line 95
    iget-object v0, p0, Ldef/bbj;->o:Ljava/lang/Object;

    iget v1, p0, Ldef/bbj;->mRequestCode:I

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->a(Ljava/lang/Object;Landroid/content/Intent;I)V

    return-void
.end method

.method public final my(I)Ldef/bbj;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 72
    iput p1, p0, Ldef/bbj;->mRequestCode:I

    return-object p0
.end method

.method public final onCancel(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbj;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "TCancel;>;)TReturner;"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Ldef/bbj;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method public abstract start()V
.end method
