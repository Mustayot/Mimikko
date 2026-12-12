.class public Ldef/tx;
.super Ldef/aam;
.source "MediaInformationBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "minf"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "minf"

    .line 29
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CF()Ldef/um;
    .locals 3

    .line 33
    invoke-virtual {p0}, Ldef/tx;->Ch()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/sv;

    .line 34
    instance-of v2, v1, Ldef/um;

    if-eqz v2, :cond_0

    .line 35
    check-cast v1, Ldef/um;

    return-object v1
.end method

.method public CG()Ldef/ss;
    .locals 3

    .line 42
    invoke-virtual {p0}, Ldef/tx;->Ch()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/sv;

    .line 43
    instance-of v2, v1, Ldef/ss;

    if-eqz v2, :cond_0

    .line 44
    check-cast v1, Ldef/ss;

    return-object v1
.end method
