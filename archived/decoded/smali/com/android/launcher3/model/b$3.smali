.class Lcom/android/launcher3/model/b$3;
.super Ljava/lang/Object;
.source "BaseModelUpdateTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/model/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic acO:Lcom/android/launcher3/model/b;

.field final synthetic acQ:Lcom/android/launcher3/util/r;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/util/r;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/android/launcher3/model/b$3;->acO:Lcom/android/launcher3/model/b;

    iput-object p2, p0, Lcom/android/launcher3/model/b$3;->acQ:Lcom/android/launcher3/util/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/android/launcher3/model/b$3;->acQ:Lcom/android/launcher3/util/r;

    invoke-interface {p1, v0}, Lcom/android/launcher3/LauncherModel$b;->a(Lcom/android/launcher3/util/r;)V

    return-void
.end method
