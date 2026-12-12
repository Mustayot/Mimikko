.class final Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;
.super Landroid/util/Property;
.source "AllAppsRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/AllAppsRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/android/launcher3/allapps/AllAppsRecyclerView;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Ljava/lang/Float;)V
    .locals 0

    .line 82
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setContentTranslationY(F)V

    return-void
.end method

.method public e(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ljava/lang/Float;
    .locals 0

    .line 77
    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getContentTranslationY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 74
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;->e(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 74
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;->a(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Ljava/lang/Float;)V

    return-void
.end method
