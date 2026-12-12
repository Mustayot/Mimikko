.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;
.super Ljava/lang/Object;
.source "GestureDrawerLayout.java"

# interfaces
.implements Ldef/ayp;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic com:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;->com:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;->com:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)Ldef/aym;

    move-result-object v0

    invoke-interface {v0}, Ldef/aym;->akh()Z

    move-result v0

    return v0
.end method

.method public lx(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 201
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;->com:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V

    goto :goto_0

    .line 198
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout$1;->com:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
