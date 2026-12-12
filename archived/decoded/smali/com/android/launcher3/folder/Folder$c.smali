.class Lcom/android/launcher3/folder/Folder$c;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;)V
    .locals 1

    .line 1696
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$c;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1697
    iget-object v0, p1, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/q$a;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 1702
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$c;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$c;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/q;->a(Lcom/android/launcher3/q$a;)V

    .line 1703
    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$c;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->qk()V

    return-void
.end method
