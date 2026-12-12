.class public Ldef/ux;
.super Ldef/aam;
.source "TrackBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "trak"


# instance fields
.field private aMx:Ldef/um;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "trak"

    .line 36
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CF()Ldef/um;
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/ux;->aMx:Ldef/um;

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Ldef/ux;->aMx:Ldef/um;

    return-object v0

    .line 57
    :cond_0
    invoke-virtual {p0}, Ldef/ux;->DJ()Ldef/tv;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 59
    invoke-virtual {v0}, Ldef/tv;->CA()Ldef/tx;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 61
    invoke-virtual {v0}, Ldef/tx;->CF()Ldef/um;

    move-result-object v0

    iput-object v0, p0, Ldef/ux;->aMx:Ldef/um;

    .line 62
    iget-object v0, p0, Ldef/ux;->aMx:Ldef/um;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public DI()Ldef/uy;
    .locals 3

    .line 40
    invoke-virtual {p0}, Ldef/ux;->Ch()Ljava/util/List;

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

    .line 41
    instance-of v2, v1, Ldef/uy;

    if-eqz v2, :cond_0

    .line 42
    check-cast v1, Ldef/uy;

    return-object v1
.end method

.method public DJ()Ldef/tv;
    .locals 3

    .line 71
    invoke-virtual {p0}, Ldef/ux;->Ch()Ljava/util/List;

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

    .line 72
    instance-of v2, v1, Ldef/tv;

    if-eqz v2, :cond_0

    .line 73
    check-cast v1, Ldef/tv;

    return-object v1
.end method

.method public F(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/sv;",
            ">;)V"
        }
    .end annotation

    .line 81
    invoke-super {p0, p1}, Ldef/aam;->F(Ljava/util/List;)V

    const/4 p1, 0x0

    .line 82
    iput-object p1, p0, Ldef/ux;->aMx:Ldef/um;

    return-void
.end method
