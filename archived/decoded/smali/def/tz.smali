.class public Ldef/tz;
.super Ldef/aam;
.source "MovieBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "moov"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "moov"

    .line 33
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CH()[J
    .locals 5

    .line 48
    const-class v0, Ldef/ux;

    invoke-virtual {p0, v0}, Ldef/tz;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 49
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [J

    const/4 v2, 0x0

    .line 50
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    return-object v1

    .line 51
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ux;

    invoke-virtual {v3}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v3

    invoke-virtual {v3}, Ldef/uy;->DK()J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public CI()Ldef/ua;
    .locals 3

    .line 57
    invoke-virtual {p0}, Ldef/tz;->Ch()Ljava/util/List;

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

    .line 58
    instance-of v2, v1, Ldef/ua;

    if-eqz v2, :cond_0

    .line 59
    check-cast v1, Ldef/ua;

    return-object v1
.end method

.method public getTrackCount()I
    .locals 1

    .line 37
    const-class v0, Ldef/ux;

    invoke-virtual {p0, v0}, Ldef/tz;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
