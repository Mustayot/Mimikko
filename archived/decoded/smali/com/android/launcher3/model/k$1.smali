.class Lcom/android/launcher3/model/k$1;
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
.field final synthetic aeO:Lcom/android/launcher3/az;

.field final synthetic aeP:Lcom/android/launcher3/model/k;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/k;Lcom/android/launcher3/az;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/android/launcher3/model/k$1;->aeP:Lcom/android/launcher3/model/k;

    iput-object p2, p0, Lcom/android/launcher3/model/k$1;->aeO:Lcom/android/launcher3/az;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/android/launcher3/model/k$1;->aeO:Lcom/android/launcher3/az;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->a(Lcom/android/launcher3/az;)V

    return-void
.end method
