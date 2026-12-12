.class Lcom/android/launcher3/model/k$3;
.super Ljava/lang/Object;
.source "PackageInstallStateChangedTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/k;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mp:Ljava/util/HashSet;

.field final synthetic aeP:Lcom/android/launcher3/model/k;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/k;Ljava/util/HashSet;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/android/launcher3/model/k$3;->aeP:Lcom/android/launcher3/model/k;

    iput-object p2, p0, Lcom/android/launcher3/model/k$3;->Mp:Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/android/launcher3/model/k$3;->Mp:Ljava/util/HashSet;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->a(Ljava/util/HashSet;)V

    return-void
.end method
