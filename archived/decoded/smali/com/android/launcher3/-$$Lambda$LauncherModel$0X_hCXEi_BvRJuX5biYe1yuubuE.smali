.class public final synthetic Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/android/launcher3/LauncherModel;

.field private final synthetic f$1:Lcom/android/launcher3/bg;


# direct methods
.method public synthetic constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bg;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;->f$0:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;->f$1:Lcom/android/launcher3/bg;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;->f$0:Lcom/android/launcher3/LauncherModel;

    iget-object v1, p0, Lcom/android/launcher3/-$$Lambda$LauncherModel$0X_hCXEi_BvRJuX5biYe1yuubuE;->f$1:Lcom/android/launcher3/bg;

    invoke-static {v0, v1}, Lcom/android/launcher3/LauncherModel;->lambda$0X_hCXEi_BvRJuX5biYe1yuubuE(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bg;)V

    return-void
.end method
