.class public final synthetic Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;

.field private final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;->f$0:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;->f$0:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$utO0jGZaogfxboAxSqBspMgNR7c;->f$1:Z

    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherModel;->lambda$utO0jGZaogfxboAxSqBspMgNR7c(Landroid/content/Context;Z)V

    return-void
.end method
