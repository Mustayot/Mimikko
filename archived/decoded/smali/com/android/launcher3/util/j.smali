.class public Lcom/android/launcher3/util/j;
.super Ljava/lang/Object;
.source "InstantAppResolver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aP(Landroid/content/Context;)Lcom/android/launcher3/util/j;
    .locals 2

    .line 34
    const-class v0, Lcom/android/launcher3/util/j;

    sget v1, Lcom/android/launcher3/ba$q;->instant_app_resolver_class:I

    invoke-static {v0, p0, v1}, Lcom/android/launcher3/bf;->a(Ljava/lang/Class;Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/util/j;

    return-object p0
.end method


# virtual methods
.method public b(Landroid/content/pm/ApplicationInfo;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public sU()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
