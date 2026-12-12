.class public Lcom/android/launcher3/popup/b$a;
.super Lcom/android/launcher3/popup/b;
.source "SystemShortcut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 87
    sget v0, Lcom/android/launcher3/ba$h;->ic_info_no_shadow:I

    sget v1, Lcom/android/launcher3/ba$q;->app_info_drop_target_label:I

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/popup/b;-><init>(II)V

    return-void
.end method


# virtual methods
.method public b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;
    .locals 1

    .line 93
    new-instance v0, Lcom/android/launcher3/popup/b$a$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/popup/b$a$1;-><init>(Lcom/android/launcher3/popup/b$a;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)V

    return-object v0
.end method
