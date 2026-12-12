.class Lcom/android/launcher3/Launcher$4;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->q(J)Lcom/android/launcher3/folder/FolderIcon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AL:J


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;J)V
    .locals 0

    .line 1641
    iput-object p1, p0, Lcom/android/launcher3/Launcher$4;->AK:Lcom/android/launcher3/Launcher;

    iput-wide p2, p0, Lcom/android/launcher3/Launcher$4;->AL:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 3

    if-eqz p1, :cond_0

    .line 1644
    iget-wide p1, p1, Lcom/android/launcher3/aa;->id:J

    iget-wide v0, p0, Lcom/android/launcher3/Launcher$4;->AL:J

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
