.class Lcom/android/launcher3/util/f$2;
.super Ljava/lang/Object;
.source "FlingAnimation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/f;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic amg:Lcom/android/launcher3/util/f;


# direct methods
.method constructor <init>(Lcom/android/launcher3/util/f;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/android/launcher3/util/f$2;->amg:Lcom/android/launcher3/util/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/util/f$2;->amg:Lcom/android/launcher3/util/f;

    invoke-static {v0}, Lcom/android/launcher3/util/f;->a(Lcom/android/launcher3/util/f;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jR()V

    .line 99
    iget-object v0, p0, Lcom/android/launcher3/util/f$2;->amg:Lcom/android/launcher3/util/f;

    invoke-static {v0}, Lcom/android/launcher3/util/f;->b(Lcom/android/launcher3/util/f;)Lcom/android/launcher3/ButtonDropTarget;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/util/f$2;->amg:Lcom/android/launcher3/util/f;

    iget-object v1, v1, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ButtonDropTarget;->f(Lcom/android/launcher3/m$a;)V

    return-void
.end method
