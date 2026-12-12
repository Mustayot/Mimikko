.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "QuickMenuAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d"
.end annotation


# instance fields
.field Ua:Landroid/widget/ImageView;

.field coB:Lcom/daimajia/swipe/SwipeLayout;

.field coC:Landroid/view/ViewGroup;

.field coD:Landroid/widget/TextView;

.field final synthetic coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;Landroid/view/View;)V
    .locals 1

    .line 213
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    .line 214
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 215
    sget v0, Lcom/android/launcher3/ba$j;->swipe:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/daimajia/swipe/SwipeLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    .line 216
    sget v0, Lcom/android/launcher3/ba$j;->surface:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coC:Landroid/view/ViewGroup;

    .line 217
    sget v0, Lcom/android/launcher3/ba$j;->image:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->Ua:Landroid/widget/ImageView;

    .line 218
    sget v0, Lcom/android/launcher3/ba$j;->label:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coD:Landroid/widget/TextView;

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    invoke-virtual {v0, p1}, Lcom/daimajia/swipe/SwipeLayout;->a(Lcom/daimajia/swipe/SwipeLayout$f;)V

    .line 220
    sget p1, Lcom/android/launcher3/ba$j;->surface:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    sget p1, Lcom/android/launcher3/ba$j;->exchange:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 226
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 227
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->getLayoutPosition()I

    move-result v1

    .line 228
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 231
    :cond_0
    sget v2, Lcom/android/launcher3/ba$j;->surface:I

    if-ne v0, v2, :cond_3

    .line 232
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    invoke-virtual {v0}, Lcom/daimajia/swipe/SwipeLayout;->getOpenStatus()Lcom/daimajia/swipe/SwipeLayout$Status;

    move-result-object v0

    sget-object v2, Lcom/daimajia/swipe/SwipeLayout$Status;->Close:Lcom/daimajia/swipe/SwipeLayout$Status;

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 237
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->path:Ljava/lang/String;

    iget-object v5, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->className:Ljava/lang/String;

    iget-object v7, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->label:Ljava/lang/String;

    move-object v3, p1

    invoke-static/range {v2 .. v7}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->a(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    .line 239
    :cond_3
    sget p1, Lcom/android/launcher3/ba$j;->exchange:I

    if-ne v0, p1, :cond_4

    .line 240
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Gc()V

    .line 241
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->d(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 242
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->d(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coB:Lcom/daimajia/swipe/SwipeLayout;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$d;->coE:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;->a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)V

    :cond_4
    :goto_1
    return-void
.end method
