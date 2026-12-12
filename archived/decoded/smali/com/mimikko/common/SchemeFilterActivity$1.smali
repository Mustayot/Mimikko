.class Lcom/mimikko/common/SchemeFilterActivity$1;
.super Ljava/lang/Object;
.source "SchemeFilterActivity.java"

# interfaces
.implements Ldef/ats;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/SchemeFilterActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CV:Landroid/net/Uri;

.field final synthetic bHF:Lcom/mimikko/common/SchemeFilterActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/common/SchemeFilterActivity;Landroid/net/Uri;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->bHF:Lcom/mimikko/common/SchemeFilterActivity;

    iput-object p2, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->CV:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/att;)V
    .locals 2

    const-string p1, "SchameFilterActivity"

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFound uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->CV:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ldef/att;)V
    .locals 2

    const-string p1, "SchameFilterActivity"

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onLost uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->CV:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    iget-object p1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->bHF:Lcom/mimikko/common/SchemeFilterActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/SchemeFilterActivity;->Xr()V

    return-void
.end method

.method public c(Ldef/att;)V
    .locals 2

    const-string p1, "SchameFilterActivity"

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onArrival uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->CV:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d(Ldef/att;)V
    .locals 2

    const-string p1, "SchameFilterActivity"

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInterrupt uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/SchemeFilterActivity$1;->CV:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
