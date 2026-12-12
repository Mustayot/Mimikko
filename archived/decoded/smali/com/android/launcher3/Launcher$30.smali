.class Lcom/android/launcher3/Launcher$30;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Ljava/util/ArrayList;Landroid/os/UserHandle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bn:Ljava/util/ArrayList;

.field final synthetic Bo:Landroid/os/UserHandle;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;Landroid/os/UserHandle;)V
    .locals 0

    .line 4048
    iput-object p1, p0, Lcom/android/launcher3/Launcher$30;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$30;->Bn:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$30;->Bo:Landroid/os/UserHandle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4050
    iget-object v0, p0, Lcom/android/launcher3/Launcher$30;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$30;->Bn:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/launcher3/Launcher$30;->Bo:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Launcher;->a(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    return-void
.end method
