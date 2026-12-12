.class public final synthetic Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/android/launcher3/Workspace;

.field private final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/launcher3/Workspace;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;->f$0:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;->f$0:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg;->f$1:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/android/launcher3/Workspace;->lambda$pQBbMTHYTW4bAPR6tFReE07TYVg(Lcom/android/launcher3/Workspace;Landroid/content/Context;)V

    return-void
.end method
