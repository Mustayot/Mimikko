.class Ldef/anz$a;
.super Ljava/lang/Object;
.source "NoDatabaseImpl.java"

# interfaces
.implements Ldef/any$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic bxk:Ldef/anz;


# direct methods
.method constructor <init>(Ldef/anz;)V
    .locals 0

    .line 191
    iput-object p1, p0, Ldef/anz$a;->bxk:Ldef/anz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public TC()V
    .locals 0

    return-void
.end method

.method public a(ILcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 0

    return-void
.end method

.method public d(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 0

    return-void
.end method

.method public e(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V
    .locals 0

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadModel;",
            ">;"
        }
    .end annotation

    .line 195
    new-instance v0, Ldef/anz$b;

    iget-object v1, p0, Ldef/anz$a;->bxk:Ldef/anz;

    invoke-direct {v0, v1}, Ldef/anz$b;-><init>(Ldef/anz;)V

    return-object v0
.end method
