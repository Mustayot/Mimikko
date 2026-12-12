.class public final Ldef/zb$a;
.super Ljava/lang/Object;
.source "Pinyin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/zb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field aST:Ldef/zi;

.field aSU:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/zg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/zg;",
            ">;)V"
        }
    .end annotation

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    .line 149
    :cond_0
    new-instance p1, Ldef/za;

    invoke-direct {p1}, Ldef/za;-><init>()V

    iput-object p1, p0, Ldef/zb$a;->aST:Ldef/zi;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ldef/zb$1;)V
    .locals 0

    .line 138
    invoke-direct {p0, p1}, Ldef/zb$a;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method GW()Ldef/zi;
    .locals 1

    .line 175
    iget-object v0, p0, Ldef/zb$a;->aST:Ldef/zi;

    return-object v0
.end method

.method GX()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/zg;",
            ">;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    return-object v0
.end method

.method public b(Ldef/zg;)Ldef/zb$a;
    .locals 1

    if-eqz p1, :cond_1

    .line 160
    iget-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    if-nez v0, :cond_0

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    .line 162
    iget-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 163
    :cond_0
    iget-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 164
    iget-object v0, p0, Ldef/zb$a;->aSU:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-object p0
.end method

.method valid()Z
    .locals 1

    .line 171
    invoke-virtual {p0}, Ldef/zb$a;->GX()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/zb$a;->GW()Ldef/zi;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
