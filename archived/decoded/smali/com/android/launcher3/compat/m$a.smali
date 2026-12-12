.class public final Lcom/android/launcher3/compat/m$a;
.super Ljava/lang/Object;
.source "PackageInstallerCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final componentName:Landroid/content/ComponentName;

.field public final packageName:Ljava/lang/String;

.field public final progress:I

.field public final state:I


# direct methods
.method private constructor <init>(Landroid/content/pm/PackageInstaller$SessionInfo;)V
    .locals 3
    .param p1    # Landroid/content/pm/PackageInstaller$SessionInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 68
    iput v0, p0, Lcom/android/launcher3/compat/m$a;->state:I

    .line 69
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    .line 70
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/launcher3/compat/m$a;->componentName:Landroid/content/ComponentName;

    .line 71
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getProgress()F

    move-result p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/android/launcher3/compat/m$a;->progress:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p2, p0, Lcom/android/launcher3/compat/m$a;->state:I

    .line 76
    iput-object p1, p0, Lcom/android/launcher3/compat/m$a;->packageName:Ljava/lang/String;

    .line 77
    new-instance p2, Landroid/content/ComponentName;

    const-string v0, ""

    invoke-direct {p2, p1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/android/launcher3/compat/m$a;->componentName:Landroid/content/ComponentName;

    .line 78
    iput p3, p0, Lcom/android/launcher3/compat/m$a;->progress:I

    return-void
.end method

.method public static a(Landroid/content/pm/PackageInstaller$SessionInfo;)Lcom/android/launcher3/compat/m$a;
    .locals 1

    .line 82
    new-instance v0, Lcom/android/launcher3/compat/m$a;

    invoke-direct {v0, p0}, Lcom/android/launcher3/compat/m$a;-><init>(Landroid/content/pm/PackageInstaller$SessionInfo;)V

    return-object v0
.end method

.method public static d(ILjava/lang/String;)Lcom/android/launcher3/compat/m$a;
    .locals 2

    .line 86
    new-instance v0, Lcom/android/launcher3/compat/m$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/android/launcher3/compat/m$a;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method
