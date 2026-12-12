.class public Ldef/bff;
.super Ljava/lang/Object;
.source "ThemeApplyEvent.java"


# instance fields
.field cQY:Ljava/lang/String;

.field cQZ:Ljava/lang/String;

.field cRa:Ljava/lang/String;

.field cRb:Z

.field cRc:Z

.field cRd:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldef/bfg;",
            ">;"
        }
    .end annotation
.end field

.field themeType:I

.field versionCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 17
    iput-object v0, p0, Ldef/bff;->cQY:Ljava/lang/String;

    const-string v0, ""

    .line 18
    iput-object v0, p0, Ldef/bff;->cQZ:Ljava/lang/String;

    const-string v0, ""

    .line 19
    iput-object v0, p0, Ldef/bff;->cRa:Ljava/lang/String;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Ldef/bff;->versionCode:I

    .line 22
    iput v0, p0, Ldef/bff;->themeType:I

    .line 24
    iput-boolean v0, p0, Ldef/bff;->cRb:Z

    .line 25
    iput-boolean v0, p0, Ldef/bff;->cRc:Z

    return-void
.end method


# virtual methods
.method public a(Ldef/bfg;)Ldef/bff;
    .locals 1

    .line 55
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public ab(Landroid/app/Activity;)Ldef/bfe;
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    new-instance v0, Ldef/bfe;

    invoke-direct {v0, p1, p0}, Ldef/bfe;-><init>(Landroid/app/Activity;Ldef/bff;)V

    .line 30
    invoke-virtual {v0}, Ldef/bfe;->ats()V

    return-object v0
.end method

.method public eF(Z)Ldef/bff;
    .locals 0

    .line 50
    iput-boolean p1, p0, Ldef/bff;->cRc:Z

    return-object p0
.end method

.method public eG(Z)V
    .locals 0

    .line 60
    iput-boolean p1, p0, Ldef/bff;->cRb:Z

    return-void
.end method

.method public hV(Ljava/lang/String;)Ldef/bff;
    .locals 0

    .line 35
    iput-object p1, p0, Ldef/bff;->cQZ:Ljava/lang/String;

    return-object p0
.end method

.method public hW(Ljava/lang/String;)Ldef/bff;
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/bff;->cRa:Ljava/lang/String;

    return-object p0
.end method

.method public hX(Ljava/lang/String;)Ldef/bff;
    .locals 0

    .line 64
    iput-object p1, p0, Ldef/bff;->cQY:Ljava/lang/String;

    return-object p0
.end method

.method public nI(I)Ldef/bff;
    .locals 0

    .line 45
    iput p1, p0, Ldef/bff;->themeType:I

    return-object p0
.end method

.method public nJ(I)Ldef/bff;
    .locals 0

    .line 69
    iput p1, p0, Ldef/bff;->versionCode:I

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ThemeApplyEvent{themeName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bff;->cQY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", themePkgName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bff;->cQZ:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", themeFilePath=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bff;->cRa:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", versionCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bff;->versionCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", themeType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bff;->themeType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", applyWallpapers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/bff;->cRb:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", autoFinishActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/bff;->cRc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", listener="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
