.class Lcom/android/launcher3/Launcher$13;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic ns:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/lang/String;)V
    .locals 0

    .line 2600
    iput-object p1, p0, Lcom/android/launcher3/Launcher$13;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$13;->ns:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2602
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    .line 2603
    iget-object p2, p0, Lcom/android/launcher3/Launcher$13;->AK:Lcom/android/launcher3/Launcher;

    iget-object p2, p2, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v0, p0, Lcom/android/launcher3/Launcher$13;->ns:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lcom/android/launcher3/Workspace;->f(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-void
.end method
