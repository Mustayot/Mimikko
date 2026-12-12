.class Lcom/android/launcher3/folder/Folder$8;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->f(Lcom/android/launcher3/bb;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;

.field final synthetic Zc:Lcom/android/launcher3/bb;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/bb;)V
    .locals 0

    .line 1545
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$8;->Za:Lcom/android/launcher3/folder/Folder;

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$8;->Zc:Lcom/android/launcher3/bb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    .line 1549
    iget-object p2, p0, Lcom/android/launcher3/folder/Folder$8;->Zc:Lcom/android/launcher3/bb;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
