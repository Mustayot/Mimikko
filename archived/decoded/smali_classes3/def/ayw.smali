.class Ldef/ayw;
.super Ljava/lang/Object;
.source "HuaweiFilter.java"

# interfaces
.implements Ldef/ayx$a;


# instance fields
.field private csE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ldef/ayw;->csE:Ljava/util/List;

    .line 13
    iget-object v0, p0, Ldef/ayw;->csE:Ljava/util/List;

    const-string v1, "com.android.gallery3d"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 14
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v0, :cond_0

    .line 15
    iget-object v0, p0, Ldef/ayw;->csE:Ljava/util/List;

    const-string v1, "com.android.mediacenter"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public gz(Ljava/lang/String;)Z
    .locals 2

    .line 20
    iget-object v0, p0, Ldef/ayw;->csE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 22
    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
