.class public Lcom/android/launcher3/allapps/e;
.super Ljava/lang/Object;
.source "AlphabeticalAppsList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/e$a;,
        Lcom/android/launcher3/allapps/e$b;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final PW:Z = false

.field protected static final PY:I = 0x0

.field protected static final PZ:I = 0x1

.field public static final TAG:Ljava/lang/String; = "MimikkoSectionAlphabeticalAppsList"


# instance fields
.field protected Od:I

.field protected Oe:I

.field protected final Qa:I

.field private Qb:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

.field protected final Qc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qd:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/android/launcher3/util/b;",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qe:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qf:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/allapps/e$a;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/allapps/e$b;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qh:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final Qi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field

.field protected final Qj:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/discovery/a;",
            ">;"
        }
    .end annotation
.end field

.field private Qk:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/util/b;",
            ">;"
        }
    .end annotation
.end field

.field private Ql:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Qm:Lcom/android/launcher3/compat/a;

.field private Qn:Lcom/android/launcher3/allapps/f;

.field protected Qo:I

.field protected mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 56
    iput v0, p0, Lcom/android/launcher3/allapps/e;->Qa:I

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    .line 169
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    .line 185
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Ql:Ljava/util/HashMap;

    .line 199
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->pD:Lcom/android/launcher3/Launcher;

    .line 200
    new-instance v0, Lcom/android/launcher3/compat/a;

    invoke-direct {v0, p1}, Lcom/android/launcher3/compat/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qm:Lcom/android/launcher3/compat/a;

    .line 201
    new-instance v0, Lcom/android/launcher3/allapps/f;

    invoke-direct {v0, p1}, Lcom/android/launcher3/allapps/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/e;->Qn:Lcom/android/launcher3/allapps/f;

    return-void
.end method

.method private a(Ljava/lang/CharSequence;Z)Ljava/lang/String;
    .locals 1

    .line 699
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Ql:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 701
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qm:Lcom/android/launcher3/compat/a;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/compat/a;->b(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    move-result-object v0

    .line 702
    iget-object p2, p0, Lcom/android/launcher3/allapps/e;->Ql:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private m(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 311
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 314
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 315
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/c;

    .line 316
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/util/c;->g(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/e;

    if-eqz v1, :cond_2

    .line 318
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/android/launcher3/allapps/e;->Oe:I

    if-ne v1, v2, :cond_1

    :cond_3
    return-object v0
.end method

.method private n(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 366
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 368
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 370
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    const-string v3, ""

    .line 371
    invoke-static {v1, v3, v2, v1}, Lcom/android/launcher3/allapps/e$a;->a(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;

    move-result-object v3

    .line 372
    iput v1, v3, Lcom/android/launcher3/allapps/e$a;->Qt:I

    .line 373
    iget-object v4, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v4, v1, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 374
    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v3, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 375
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {v2, v1}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyItemChanged(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private os()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation

    .line 665
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 666
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    return-object v0

    .line 669
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 670
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/b;

    .line 671
    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    if-eqz v2, :cond_1

    .line 673
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 678
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_5

    const/4 v1, 0x0

    .line 679
    :goto_1
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 680
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/discovery/a;

    .line 681
    iget-boolean v3, v2, Lcom/android/launcher3/discovery/a;->TQ:Z

    if-eqz v3, :cond_3

    .line 682
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 685
    :cond_4
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qn:Lcom/android/launcher3/allapps/f;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_5
    return-object v0
.end method


# virtual methods
.method public A(II)V
    .locals 0

    .line 208
    iput p1, p0, Lcom/android/launcher3/allapps/e;->Od:I

    .line 209
    iput p2, p0, Lcom/android/launcher3/allapps/e;->Oe:I

    .line 211
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->on()V

    return-void
.end method

.method protected B(II)V
    .locals 5

    .line 571
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oi()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 572
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->or()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_1

    .line 591
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oj()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 592
    iget-object p2, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    add-int/lit8 v0, p1, 0x1

    invoke-static {p1}, Lcom/android/launcher3/allapps/e$a;->aN(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 594
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    add-int/lit8 v0, p1, 0x1

    invoke-static {p1}, Lcom/android/launcher3/allapps/e$a;->aP(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 596
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/launcher3/allapps/e$a;->aR(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 573
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    add-int/lit8 v1, p1, 0x1

    invoke-static {p1}, Lcom/android/launcher3/allapps/e$a;->aQ(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 575
    :goto_2
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_4

    .line 576
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/discovery/a;

    .line 577
    iget-boolean v2, v0, Lcom/android/launcher3/discovery/a;->TQ:Z

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v1, 0x1

    const-string v3, ""

    add-int/lit8 v4, p2, 0x1

    .line 581
    invoke-static {v1, v3, v0, p2}, Lcom/android/launcher3/allapps/e$a;->c(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p2

    .line 583
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v1, v2

    move p2, v4

    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 586
    :cond_4
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->or()Z

    move-result p1

    if-nez p1, :cond_5

    .line 587
    iget-object p1, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/android/launcher3/allapps/e$a;->aR(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_4
    return-void
.end method

.method public a(Lcom/android/launcher3/util/c;)Lcom/android/launcher3/e;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;)",
            "Lcom/android/launcher3/e;"
        }
    .end annotation

    .line 691
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/util/c;->g(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/e;

    return-object p1
.end method

.method public a(Lcom/android/launcher3/discovery/b;Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/discovery/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 296
    iput-object p2, p0, Lcom/android/launcher3/allapps/e;->Qb:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    .line 297
    sget-object v0, Lcom/android/launcher3/allapps/e$1;->Qp:[I

    invoke-virtual {p2}, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->ordinal()I

    move-result p2

    aget p2, v0, p2

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 302
    :pswitch_0
    iget-object p2, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    new-instance v0, Lcom/android/launcher3/discovery/a;

    invoke-direct {v0, p1}, Lcom/android/launcher3/discovery/a;-><init>(Lcom/android/launcher3/discovery/b;)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 299
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 305
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->on()V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public g(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/android/launcher3/allapps/e;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    return-void
.end method

.method public j(Ljava/util/ArrayList;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/util/b;",
            ">;)Z"
        }
    .end annotation

    .line 285
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_1

    .line 286
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 287
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    .line 288
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->on()V

    xor-int/lit8 p1, v1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public k(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 391
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/e;

    .line 392
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gJ()Lcom/android/launcher3/util/b;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 394
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->ol()V

    return-void
.end method

.method public kW()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    return-object v0
.end method

.method public l(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 401
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/e;

    .line 402
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gJ()Lcom/android/launcher3/util/b;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 404
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->ol()V

    return-void
.end method

.method public od()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    return-object v0
.end method

.method public oe()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/allapps/e$b;",
            ">;"
        }
    .end annotation

    .line 239
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    return-object v0
.end method

.method public of()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/allapps/e$a;",
            ">;"
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    return-object v0
.end method

.method public og()I
    .locals 1

    .line 253
    iget v0, p0, Lcom/android/launcher3/allapps/e;->Qo:I

    return v0
.end method

.method public oh()I
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public oi()Z
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public oj()Z
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qk:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ok()Z
    .locals 1

    .line 278
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oj()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->or()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qj:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected ol()V
    .locals 6

    .line 412
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 413
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 414
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qn:Lcom/android/launcher3/allapps/f;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 427
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->om()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 433
    new-instance v1, Ljava/util/TreeMap;

    new-instance v2, Lcom/android/launcher3/util/l;

    invoke-direct {v2}, Lcom/android/launcher3/util/l;-><init>()V

    invoke-direct {v1, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 434
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/e;

    .line 436
    iget-object v4, v3, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-direct {p0, v4, v0}, Lcom/android/launcher3/allapps/e;->a(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    move-result-object v4

    .line 439
    invoke-virtual {v1, v4}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    if-nez v5, :cond_0

    .line 441
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 442
    invoke-virtual {v1, v4, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    :cond_0
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 448
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 449
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 450
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 454
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qc:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    .line 456
    iget-object v2, v2, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-direct {p0, v2, v0}, Lcom/android/launcher3/allapps/e;->a(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    goto :goto_2

    .line 462
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->on()V

    return-void
.end method

.method protected om()Z
    .locals 3

    .line 468
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 469
    sget-object v1, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 470
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v2

    if-eq v1, v2, :cond_1

    .line 471
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 472
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TW"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 473
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected on()V
    .locals 0

    .line 482
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->op()V

    .line 483
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oo()V

    return-void
.end method

.method protected oo()V
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method protected op()V
    .locals 10

    .line 501
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 502
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 503
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 519
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 520
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oi()Z

    move-result v0

    if-nez v0, :cond_2

    .line 521
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    invoke-direct {p0, v3}, Lcom/android/launcher3/allapps/e;->m(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 523
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 525
    new-instance v0, Lcom/android/launcher3/allapps/e$b;

    const-string v3, ""

    invoke-direct {v0, v3}, Lcom/android/launcher3/allapps/e$b;-><init>(Ljava/lang/String;)V

    .line 526
    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 529
    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/e;

    add-int/lit8 v6, v1, 0x1

    const-string v7, ""

    add-int/lit8 v8, v4, 0x1

    .line 530
    invoke-static {v1, v7, v5, v4}, Lcom/android/launcher3/allapps/e$a;->a(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;

    move-result-object v1

    .line 532
    iget-object v4, v0, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    if-nez v4, :cond_0

    .line 533
    iput-object v1, v0, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    .line 535
    :cond_0
    iget-object v4, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 536
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v6

    move v4, v8

    goto :goto_0

    .line 539
    :cond_1
    iget-object v3, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    add-int/lit8 v5, v1, 0x1

    invoke-static {v1}, Lcom/android/launcher3/allapps/e$a;->aO(I)Lcom/android/launcher3/allapps/e$a;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v1, v5

    goto :goto_1

    :cond_2
    move-object v0, v2

    const/4 v4, 0x0

    .line 543
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->om()Z

    move-result v3

    .line 546
    invoke-direct {p0}, Lcom/android/launcher3/allapps/e;->os()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/e;

    .line 547
    iget-object v7, v6, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-direct {p0, v7, v3}, Lcom/android/launcher3/allapps/e;->a(Ljava/lang/CharSequence;Z)Ljava/lang/String;

    move-result-object v7

    .line 550
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 552
    new-instance v0, Lcom/android/launcher3/allapps/e$b;

    invoke-direct {v0, v7}, Lcom/android/launcher3/allapps/e$b;-><init>(Ljava/lang/String;)V

    .line 553
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v7

    :cond_3
    add-int/lit8 v8, v1, 0x1

    add-int/lit8 v9, v4, 0x1

    .line 557
    invoke-static {v1, v7, v6, v4}, Lcom/android/launcher3/allapps/e$a;->b(ILjava/lang/String;Lcom/android/launcher3/e;I)Lcom/android/launcher3/allapps/e$a;

    move-result-object v1

    .line 558
    iget-object v4, v0, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    if-nez v4, :cond_4

    .line 559
    iput-object v1, v0, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    .line 561
    :cond_4
    iget-object v4, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 562
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qe:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v8

    move v4, v9

    goto :goto_2

    .line 565
    :cond_5
    invoke-virtual {p0, v1, v4}, Lcom/android/launcher3/allapps/e;->B(II)V

    .line 567
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->oq()V

    return-void
.end method

.method protected oq()V
    .locals 8

    .line 603
    iget v0, p0, Lcom/android/launcher3/allapps/e;->Od:I

    if-eqz v0, :cond_6

    const/4 v0, -0x1

    .line 609
    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qf:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/allapps/e$a;

    .line 610
    iput v2, v5, Lcom/android/launcher3/allapps/e$a;->Qs:I

    .line 611
    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v7}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aI(I)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    .line 613
    :cond_1
    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v7}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 614
    iget v7, p0, Lcom/android/launcher3/allapps/e;->Od:I

    rem-int v7, v3, v7

    if-nez v7, :cond_2

    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x0

    .line 618
    :cond_2
    iput v0, v5, Lcom/android/launcher3/allapps/e$a;->Qs:I

    .line 619
    iput v4, v5, Lcom/android/launcher3/allapps/e$a;->Qt:I

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v4, v6

    goto :goto_0

    :cond_3
    add-int/2addr v0, v6

    .line 624
    iput v0, p0, Lcom/android/launcher3/allapps/e;->Qo:I

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    packed-switch v6, :pswitch_data_0

    goto :goto_3

    .line 642
    :pswitch_0
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 644
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/allapps/e$b;

    .line 645
    iget-object v5, v4, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    .line 646
    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v5}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v5

    if-nez v5, :cond_4

    .line 647
    iput v1, v4, Lcom/android/launcher3/allapps/e$b;->Qx:F

    goto :goto_1

    .line 650
    :cond_4
    iput v3, v4, Lcom/android/launcher3/allapps/e$b;->Qx:F

    add-float/2addr v3, v0

    goto :goto_1

    .line 629
    :pswitch_1
    iget v2, p0, Lcom/android/launcher3/allapps/e;->Qo:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 630
    iget-object v2, p0, Lcom/android/launcher3/allapps/e;->Qg:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/allapps/e$b;

    .line 631
    iget-object v4, v3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    .line 632
    iget v5, v4, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v5}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v5

    if-nez v5, :cond_5

    .line 633
    iput v1, v3, Lcom/android/launcher3/allapps/e$b;->Qx:F

    goto :goto_2

    .line 637
    :cond_5
    iget v5, v4, Lcom/android/launcher3/allapps/e$a;->Qt:I

    int-to-float v5, v5

    iget v6, p0, Lcom/android/launcher3/allapps/e;->Od:I

    int-to-float v6, v6

    div-float v6, v0, v6

    mul-float v5, v5, v6

    .line 638
    iget v4, v4, Lcom/android/launcher3/allapps/e$a;->Qs:I

    int-to-float v4, v4

    mul-float v4, v4, v0

    add-float/2addr v4, v5

    iput v4, v3, Lcom/android/launcher3/allapps/e$b;->Qx:F

    goto :goto_2

    :cond_6
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public or()Z
    .locals 2

    .line 660
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qb:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    sget-object v1, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->START:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qb:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    sget-object v1, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->UPDATE:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setApps(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qd:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 384
    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/e;->k(Ljava/util/List;)V

    return-void
.end method

.method public setPredictedApps(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;)V"
        }
    .end annotation

    .line 342
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 343
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qh:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 345
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/e;->m(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 347
    iget-object v0, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 348
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/e;->Qi:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 349
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/e;->n(Ljava/util/List;)V

    goto :goto_0

    .line 352
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/e;->ol()V

    :cond_1
    :goto_0
    return-void
.end method
