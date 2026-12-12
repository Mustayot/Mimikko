.class public Ldef/biy;
.super Ljava/lang/Object;
.source "SkinCompatViewInflater.java"

# interfaces
.implements Lskin/support/app/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/biy$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinCompatViewInflater"


# instance fields
.field private cXv:Ldef/biy$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/biy$a;)V
    .locals 0

    .line 25
    iput-object p1, p0, Ldef/biy;->cXv:Ldef/biy$a;

    return-void
.end method

.method public createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x2a0ab7bf

    if-eq v0, v1, :cond_2

    const v1, -0x29f10381

    if-eq v0, v1, :cond_1

    const v1, 0x76a4eeca

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "android.support.v7.widget.RecyclerView"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    const-string v0, "com.mimikko.mimikkoui.toolkit.widget.MarqueeTextView"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_2

    .line 39
    :pswitch_0
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;

    invoke-direct {v0, p1, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatMarqueeTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_2

    .line 36
    :pswitch_1
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinVectorCompatTextView;

    invoke-direct {v0, p1, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinVectorCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_2

    .line 33
    :pswitch_2
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;

    invoke-direct {v0, p1, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    :goto_2
    iget-object v1, p0, Ldef/biy;->cXv:Ldef/biy$a;

    if-eqz v1, :cond_4

    .line 45
    iget-object v0, p0, Ldef/biy;->cXv:Ldef/biy$a;

    invoke-interface {v0, p1, p2, p3}, Ldef/biy$a;->createView(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    :cond_4
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
