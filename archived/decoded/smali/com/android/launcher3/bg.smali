.class public Lcom/android/launcher3/bg;
.super Ljava/lang/Object;
.source "WallpaperPartMode.java"


# instance fields
.field private JH:Z

.field private JI:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-boolean p1, p0, Lcom/android/launcher3/bg;->JH:Z

    .line 21
    iput-boolean p2, p0, Lcom/android/launcher3/bg;->JI:Z

    return-void
.end method

.method public static mA()Lcom/android/launcher3/bg;
    .locals 2

    .line 42
    new-instance v0, Lcom/android/launcher3/bg;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/bg;-><init>(ZZ)V

    return-object v0
.end method


# virtual methods
.method public my()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/android/launcher3/bg;->JH:Z

    return v0
.end method

.method public mz()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lcom/android/launcher3/bg;->JI:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WallpaperPartMode{mIsStatusBarDarkMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/launcher3/bg;->JH:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsTopMenuBarDarkMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/launcher3/bg;->JI:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
