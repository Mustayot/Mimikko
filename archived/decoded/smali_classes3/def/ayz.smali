.class public Ldef/ayz;
.super Ljava/lang/Object;
.source "MimikkoPreviewAppWidgetGroupMetaData.java"


# instance fields
.field private apf:Ljava/lang/String;

.field private csN:Ljava/lang/String;

.field private csO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field private packageName:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private zj:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aN(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;)V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Ldef/ayz;->csO:Ljava/util/List;

    return-void
.end method

.method public alZ()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Ldef/ayz;->zj:Z

    return v0
.end method

.method public ama()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/ayz;->csN:Ljava/lang/String;

    return-object v0
.end method

.method public amb()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Ldef/ayz;->apf:Ljava/lang/String;

    return-object v0
.end method

.method public amc()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/ayz;->csO:Ljava/util/List;

    return-object v0
.end method

.method public dX(Z)V
    .locals 0

    .line 41
    iput-boolean p1, p0, Ldef/ayz;->zj:Z

    return-void
.end method

.method public gB(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ldef/ayz;->csN:Ljava/lang/String;

    return-void
.end method

.method public gC(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Ldef/ayz;->apf:Ljava/lang/String;

    return-void
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Ldef/ayz;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Ldef/ayz;->title:Ljava/lang/String;

    return-object v0
.end method

.method public gy(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Ldef/ayz;->packageName:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Ldef/ayz;->title:Ljava/lang/String;

    return-void
.end method
