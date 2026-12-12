.class public abstract Ldef/bbk;
.super Ljava/lang/Object;
.source "BasicCameraWrapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Returner:",
        "Ldef/bbk;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cEe:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field final mContext:Landroid/content/Context;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field mRequestCode:I

.field final o:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Ldef/bbk;->o:Ljava/lang/Object;

    .line 42
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->aM(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bbk;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;)TReturner;"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Ldef/bbk;->cDZ:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method public hq(Ljava/lang/String;)Ldef/bbk;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TReturner;"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Ldef/bbk;->cEe:Ljava/lang/String;

    return-object p0
.end method

.method public m(Landroid/content/Intent;)V
    .locals 2

    .line 83
    iget-object v0, p0, Ldef/bbk;->o:Ljava/lang/Object;

    iget v1, p0, Ldef/bbk;->mRequestCode:I

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->a(Ljava/lang/Object;Landroid/content/Intent;I)V

    return-void
.end method

.method public mz(I)Ldef/bbk;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TReturner;"
        }
    .end annotation

    .line 65
    iput p1, p0, Ldef/bbk;->mRequestCode:I

    return-object p0
.end method

.method public final onCancel(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;)TReturner;"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Ldef/bbk;->cEa:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method public abstract start()V
.end method
