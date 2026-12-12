.class public Ldef/avh;
.super Ljava/lang/Object;
.source "GuideViewBuilder.java"


# instance fields
.field private bUh:Landroid/view/LayoutInflater;

.field private bUi:Landroid/widget/LinearLayout;

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Ldef/avh;->context:Landroid/content/Context;

    .line 29
    iget-object p1, p0, Ldef/avh;->context:Landroid/content/Context;

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Ldef/avh;->bUh:Landroid/view/LayoutInflater;

    .line 30
    iget-object p1, p0, Ldef/avh;->bUh:Landroid/view/LayoutInflater;

    sget v0, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->set_defdsk_guide_container_layout:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ldef/avh;->bUi:Landroid/widget/LinearLayout;

    return-void
.end method

.method private a(Ldef/avg;)Landroid/view/View;
    .locals 5

    .line 48
    iget-object v0, p0, Ldef/avh;->bUh:Landroid/view/LayoutInflater;

    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$d;->set_defdsk_guide_item_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 49
    sget v1, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->set_defdsk_step_tip:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 50
    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$c;->set_defdsk_step_des:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 51
    invoke-virtual {p1}, Ldef/avg;->aav()I

    move-result v4

    if-lez v4, :cond_0

    .line 52
    invoke-virtual {p1}, Ldef/avg;->aav()I

    move-result v4

    invoke-direct {p0, v4}, Ldef/avh;->jT(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 54
    :cond_0
    invoke-virtual {p1}, Ldef/avg;->aaw()I

    move-result v4

    if-lez v4, :cond_1

    .line 55
    invoke-virtual {p1}, Ldef/avg;->aaw()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(I)V

    .line 57
    :cond_1
    invoke-virtual {p1}, Ldef/avg;->aax()I

    move-result v1

    if-lez v1, :cond_2

    .line 58
    invoke-virtual {p1}, Ldef/avg;->aax()I

    move-result v1

    invoke-direct {p0, v1}, Ldef/avh;->jT(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v3, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 60
    :cond_2
    invoke-virtual {p1}, Ldef/avg;->aay()I

    move-result v1

    if-lez v1, :cond_3

    .line 61
    invoke-virtual {p1}, Ldef/avg;->aay()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_3
    return-object v0
.end method

.method private jT(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 68
    :try_start_0
    iget-object v0, p0, Ldef/avh;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "HongLi"

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDrawable error=="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public aaz()Landroid/view/View;
    .locals 1

    .line 44
    iget-object v0, p0, Ldef/avh;->bUi:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public s(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ldef/avg;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 34
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/avg;

    .line 38
    invoke-direct {p0, v0}, Ldef/avh;->a(Ldef/avg;)Landroid/view/View;

    move-result-object v0

    .line 39
    iget-object v1, p0, Ldef/avh;->bUi:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method
