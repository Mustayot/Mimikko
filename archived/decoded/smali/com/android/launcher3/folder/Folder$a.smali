.class Lcom/android/launcher3/folder/Folder$a;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final UO:Lcom/android/launcher3/m$a;

.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Lcom/android/launcher3/m$a;)V
    .locals 0

    .line 1662
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$a;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1663
    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$a;->UO:Lcom/android/launcher3/m$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 2

    .line 1672
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$a;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$a;->UO:Lcom/android/launcher3/m$a;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/m$a;I)V

    return-void
.end method
