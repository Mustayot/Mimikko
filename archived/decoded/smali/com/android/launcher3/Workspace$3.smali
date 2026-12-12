.class Lcom/android/launcher3/Workspace$3;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a([ILcom/android/launcher3/CellLayout;Lcom/android/launcher3/m$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CS:Lcom/android/launcher3/aa;

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Md:Lcom/android/launcher3/av;

.field final synthetic Me:J

.field final synthetic Mf:J


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/av;JJLcom/android/launcher3/aa;)V
    .locals 0

    .line 3472
    iput-object p1, p0, Lcom/android/launcher3/Workspace$3;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$3;->Md:Lcom/android/launcher3/av;

    iput-wide p3, p0, Lcom/android/launcher3/Workspace$3;->Me:J

    iput-wide p5, p0, Lcom/android/launcher3/Workspace$3;->Mf:J

    iput-object p7, p0, Lcom/android/launcher3/Workspace$3;->CS:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 3478
    iget-object v0, p0, Lcom/android/launcher3/Workspace$3;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->mC()V

    .line 3482
    iget-object v0, p0, Lcom/android/launcher3/Workspace$3;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, p0, Lcom/android/launcher3/Workspace$3;->Md:Lcom/android/launcher3/av;

    iget-wide v3, p0, Lcom/android/launcher3/Workspace$3;->Me:J

    iget-wide v5, p0, Lcom/android/launcher3/Workspace$3;->Mf:J

    iget-object v0, p0, Lcom/android/launcher3/Workspace$3;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v7, v0, Lcom/android/launcher3/Workspace;->KC:[I

    iget-object v0, p0, Lcom/android/launcher3/Workspace$3;->CS:Lcom/android/launcher3/aa;

    iget v8, v0, Lcom/android/launcher3/aa;->spanX:I

    iget-object v0, p0, Lcom/android/launcher3/Workspace$3;->CS:Lcom/android/launcher3/aa;

    iget v9, v0, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual/range {v1 .. v9}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/av;JJ[III)V

    return-void
.end method
