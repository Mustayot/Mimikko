.class Lcom/android/launcher3/model/m$1;
.super Ljava/lang/Object;
.source "PackageUpdatedTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aeY:Ljava/util/ArrayList;

.field final synthetic aeZ:Lcom/android/launcher3/model/m;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/m;Ljava/util/ArrayList;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/android/launcher3/model/m$1;->aeZ:Lcom/android/launcher3/model/m;

    iput-object p2, p0, Lcom/android/launcher3/model/m$1;->aeY:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/android/launcher3/model/m$1;->aeY:Ljava/util/ArrayList;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->e(Ljava/util/ArrayList;)V

    return-void
.end method
