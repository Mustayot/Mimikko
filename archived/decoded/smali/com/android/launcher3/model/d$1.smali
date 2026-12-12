.class Lcom/android/launcher3/model/d$1;
.super Ljava/lang/Object;
.source "CacheDataUpdatedTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/d;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic adh:Ljava/util/ArrayList;

.field final synthetic adi:Lcom/android/launcher3/model/d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/d;Ljava/util/ArrayList;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/android/launcher3/model/d$1;->adi:Lcom/android/launcher3/model/d;

    iput-object p2, p0, Lcom/android/launcher3/model/d$1;->adh:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/model/d$1;->adh:Ljava/util/ArrayList;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->e(Ljava/util/ArrayList;)V

    return-void
.end method
