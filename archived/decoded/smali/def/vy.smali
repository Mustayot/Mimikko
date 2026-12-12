.class public Ldef/vy;
.super Ldef/aam;
.source "TrackFragmentBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "traf"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "traf"

    .line 32
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public EA()Ldef/vz;
    .locals 3
    .annotation runtime Ldef/aaw;
    .end annotation

    .line 37
    invoke-virtual {p0}, Ldef/vy;->Ch()Ljava/util/List;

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

    .line 38
    instance-of v2, v1, Ldef/vz;

    if-eqz v2, :cond_0

    .line 39
    check-cast v1, Ldef/vz;

    return-object v1
.end method
