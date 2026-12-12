.class Lcom/android/launcher3/Workspace$11;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->nD()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 4013
    iput-object p1, p0, Lcom/android/launcher3/Workspace$11;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    .line 4016
    instance-of p1, p2, Lcom/android/launcher3/m;

    if-eqz p1, :cond_0

    .line 4017
    iget-object p1, p0, Lcom/android/launcher3/Workspace$11;->Mc:Lcom/android/launcher3/Workspace;

    iget-object p1, p1, Lcom/android/launcher3/Workspace;->zS:Lcom/android/launcher3/dragndrop/b;

    check-cast p2, Lcom/android/launcher3/m;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/dragndrop/b;->c(Lcom/android/launcher3/m;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
