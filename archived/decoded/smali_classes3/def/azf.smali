.class public Ldef/azf;
.super Ljava/lang/Object;
.source "FullScreenWidgetManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FullScreenWidgetManager"


# instance fields
.field private cts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/azc;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)Ldef/azc;
    .locals 9

    .line 82
    new-instance v8, Ldef/aze;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Ldef/aze;-><init>(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)V

    return-object v8
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/android/launcher3/CellLayout;J)V
    .locals 8
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 32
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.mimikko.mimikkoui.servant_service.ServantUIService"

    long-to-int p3, p3

    int-to-long v5, p3

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object v2, p1

    .line 31
    invoke-direct/range {v0 .. v7}, Ldef/azf;->a(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)Ldef/azc;

    move-result-object p2

    .line 34
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p3, p2, p4}, Ldef/ayt;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    .line 35
    iget-object p3, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ais()Lcom/mimikko/mimikkoui/launcher3/customization/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiM()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 37
    invoke-virtual {p2}, Ldef/azc;->onResume()V

    :cond_0
    return-void
.end method

.method public aiS()V
    .locals 2

    .line 87
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 90
    :cond_0
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/azc;

    .line 91
    invoke-virtual {v1}, Ldef/azc;->onResume()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public aiT()V
    .locals 2

    .line 96
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/azc;

    .line 97
    invoke-virtual {v1}, Ldef/azc;->onPause()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aiW()V
    .locals 2

    .line 114
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/azc;

    .line 115
    invoke-virtual {v1}, Ldef/azc;->onAttachedToWindow()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public aiX()V
    .locals 2

    .line 120
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/azc;

    .line 121
    invoke-virtual {v1}, Ldef/azc;->onDetachedFromWindow()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/android/launcher3/CellLayout;J)V
    .locals 8
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 45
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.mimikko.mimikkoui.servicepage_service.ServicePageService"

    long-to-int p3, p3

    int-to-long v5, p3

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object v2, p1

    .line 44
    invoke-direct/range {v0 .. v7}, Ldef/azf;->a(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)Ldef/azc;

    move-result-object p2

    .line 47
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p3, p2, p4}, Ldef/ayt;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    .line 48
    iget-object p3, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 49
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ais()Lcom/mimikko/mimikkoui/launcher3/customization/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiM()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 50
    invoke-virtual {p2}, Ldef/azc;->onResume()V

    :cond_0
    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 4

    .line 102
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/azc;

    .line 103
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object v2

    .line 104
    invoke-virtual {v1}, Ldef/azc;->getScreenIndex()I

    move-result v3

    .line 103
    invoke-virtual {v2, v1, v3}, Ldef/ayt;->b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    .line 105
    invoke-virtual {v1}, Ldef/azc;->onDestroy()V

    .line 107
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->a(Ldef/azc;)V

    .line 108
    invoke-virtual {v1}, Ldef/azc;->clear()V

    goto :goto_0

    .line 110
    :cond_0
    iget-object p1, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public ch(J)V
    .locals 6

    .line 58
    iget-object v0, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 62
    iget-object v1, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/azc;

    .line 63
    invoke-virtual {v2}, Ldef/azc;->amh()J

    move-result-wide v3

    cmp-long v5, p1, v3

    if-nez v5, :cond_1

    move-object v0, v2

    :cond_2
    if-eqz v0, :cond_3

    .line 69
    invoke-virtual {v0}, Ldef/azc;->onPause()V

    .line 70
    invoke-virtual {v0}, Ldef/azc;->onDestroy()V

    .line 72
    :cond_3
    iget-object p1, p0, Ldef/azf;->cts:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 73
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Ldef/ayt;->b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V

    return-void
.end method
