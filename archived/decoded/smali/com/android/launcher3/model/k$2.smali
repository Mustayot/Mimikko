.class Lcom/android/launcher3/model/k$2;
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
.field final synthetic aeP:Lcom/android/launcher3/model/k;

.field final synthetic aeQ:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/k;Ljava/util/ArrayList;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/android/launcher3/model/k$2;->aeP:Lcom/android/launcher3/model/k;

    iput-object p2, p0, Lcom/android/launcher3/model/k$2;->aeQ:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/model/k$2;->aeQ:Ljava/util/ArrayList;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->g(Ljava/util/ArrayList;)V

    return-void
.end method
