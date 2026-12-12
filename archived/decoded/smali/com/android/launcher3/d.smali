.class public Lcom/android/launcher3/d;
.super Ljava/lang/Object;
.source "AppFilter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static J(Landroid/content/Context;)Lcom/android/launcher3/d;
    .locals 2

    .line 9
    const-class v0, Lcom/android/launcher3/d;

    sget v1, Lcom/android/launcher3/ba$q;->app_filter_class:I

    invoke-static {v0, p0, v1}, Lcom/android/launcher3/bf;->a(Ljava/lang/Class;Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/d;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/ComponentName;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
