.class Lcom/android/launcher3/Launcher$19;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bd:Ljava/util/List;

.field final synthetic Be:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/util/List;Z)V
    .locals 0

    .line 3547
    iput-object p1, p0, Lcom/android/launcher3/Launcher$19;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$19;->Bd:Ljava/util/List;

    iput-boolean p3, p0, Lcom/android/launcher3/Launcher$19;->Be:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3549
    iget-object v0, p0, Lcom/android/launcher3/Launcher$19;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$19;->Bd:Ljava/util/List;

    iget-boolean v2, p0, Lcom/android/launcher3/Launcher$19;->Be:Z

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Launcher;->a(Ljava/util/List;Z)V

    return-void
.end method
