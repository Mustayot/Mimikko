.class public Ldef/tv;
.super Ldef/aam;
.source "MediaBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "mdia"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "mdia"

    .line 31
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CA()Ldef/tx;
    .locals 3

    .line 35
    invoke-virtual {p0}, Ldef/tv;->Ch()Ljava/util/List;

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

    .line 36
    instance-of v2, v1, Ldef/tx;

    if-eqz v2, :cond_0

    .line 37
    check-cast v1, Ldef/tx;

    return-object v1
.end method

.method public CB()Ldef/tw;
    .locals 3

    .line 44
    invoke-virtual {p0}, Ldef/tv;->Ch()Ljava/util/List;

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

    .line 45
    instance-of v2, v1, Ldef/tw;

    if-eqz v2, :cond_0

    .line 46
    check-cast v1, Ldef/tw;

    return-object v1
.end method

.method public CC()Ldef/tp;
    .locals 3

    .line 53
    invoke-virtual {p0}, Ldef/tv;->Ch()Ljava/util/List;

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

    .line 54
    instance-of v2, v1, Ldef/tp;

    if-eqz v2, :cond_0

    .line 55
    check-cast v1, Ldef/tp;

    return-object v1
.end method
