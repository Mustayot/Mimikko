.class public Lcom/android/launcher3/allapps/c;
.super Ljava/lang/Object;
.source "AllAppsFastScrollHelper.java"

# interfaces
.implements Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;


# static fields
.field private static final Oi:I = 0x64

.field private static final Oj:I = 0xc8


# instance fields
.field private NW:Lcom/android/launcher3/allapps/e;

.field private Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

.field Ol:I

.field Om:Ljava/lang/String;

.field On:Ljava/lang/String;

.field private Oo:Z

.field private Op:Z

.field private Oq:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/support/v7/widget/RecyclerView$ViewHolder;",
            ">;"
        }
    .end annotation
.end field

.field Or:I

.field final Os:[I

.field Ot:Ljava/lang/Runnable;

.field Ou:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/e;)V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lcom/android/launcher3/allapps/c;->Ol:I

    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Oq:Ljava/util/HashSet;

    const/16 v0, 0xa

    .line 49
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Os:[I

    .line 55
    new-instance v0, Lcom/android/launcher3/allapps/c$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/allapps/c$1;-><init>(Lcom/android/launcher3/allapps/c;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Ot:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Lcom/android/launcher3/allapps/c$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/allapps/c$2;-><init>(Lcom/android/launcher3/allapps/c;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Ou:Ljava/lang/Runnable;

    .line 81
    iput-object p1, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 82
    iput-object p2, p0, Lcom/android/launcher3/allapps/c;->NW:Lcom/android/launcher3/allapps/e;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/c;)Lcom/android/launcher3/allapps/AllAppsRecyclerView;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/c;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/c;->Oo:Z

    return p1
.end method

.method private b(IILcom/android/launcher3/allapps/e$b;)V
    .locals 6

    .line 110
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 111
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c;->Ou:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 113
    invoke-direct {p0}, Lcom/android/launcher3/allapps/c;->nN()V

    .line 114
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/c;->Oo:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p3, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    .line 119
    iput-object v1, p0, Lcom/android/launcher3/allapps/c;->On:Ljava/lang/String;

    .line 120
    invoke-direct {p0}, Lcom/android/launcher3/allapps/c;->nO()V

    goto :goto_1

    .line 126
    :cond_0
    iput-object v1, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    .line 127
    iget-object v0, p3, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->On:Ljava/lang/String;

    .line 128
    iput-boolean v2, p0, Lcom/android/launcher3/allapps/c;->Oo:Z

    .line 129
    invoke-direct {p0}, Lcom/android/launcher3/allapps/c;->nO()V

    .line 134
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c;->Ou:Ljava/lang/Runnable;

    iget-boolean v3, p0, Lcom/android/launcher3/allapps/c;->Op:Z

    if-eqz v3, :cond_1

    const-wide/16 v3, 0xc8

    goto :goto_0

    :cond_1
    const-wide/16 v3, 0x64

    :goto_0
    invoke-virtual {v0, v1, v3, v4}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 143
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->NW:Lcom/android/launcher3/allapps/e;

    .line 144
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->oe()Ljava/util/List;

    move-result-object v0

    .line 145
    iget-object v1, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v1, v1, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 146
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p3, :cond_2

    const/4 p2, 0x0

    goto :goto_2

    :cond_2
    iget-object p3, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 148
    invoke-virtual {p3, v1, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->z(II)I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 149
    :goto_2
    iget-object p3, p0, Lcom/android/launcher3/allapps/c;->Os:[I

    array-length p3, p3

    sub-int/2addr p2, p1

    int-to-float p1, p2

    .line 151
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    float-to-double v0, p1

    .line 152
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-float v3, v3

    int-to-float v4, p3

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v3

    double-to-int v0, v0

    move v1, p2

    const/4 p2, 0x0

    :goto_3
    if-ge p2, p3, :cond_3

    .line 155
    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->Os:[I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, p1

    float-to-int v4, v4

    aput v4, v3, p2

    sub-int/2addr v1, v0

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 158
    :cond_3
    iput v2, p0, Lcom/android/launcher3/allapps/c;->Or:I

    .line 159
    iget-object p1, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object p2, p0, Lcom/android/launcher3/allapps/c;->Ot:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/c;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/android/launcher3/allapps/c;->nO()V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/c;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/c;->Op:Z

    return p1
.end method

.method private nN()V
    .locals 4

    .line 193
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 195
    iget-object v2, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v3, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 197
    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->Oq:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private nO()V
    .locals 6

    .line 206
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Oq:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView$ViewHolder;

    .line 207
    invoke-virtual {v1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v2

    .line 209
    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->NW:Lcom/android/launcher3/allapps/e;

    .line 211
    invoke-virtual {v3}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 212
    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v3}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/allapps/e$a;

    if-eqz v2, :cond_0

    .line 213
    iget-object v3, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    iget-object v5, v2, Lcom/android/launcher3/allapps/e$a;->Qr:Ljava/lang/String;

    .line 214
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v2, v2, Lcom/android/launcher3/allapps/e$a;->position:I

    iget v3, p0, Lcom/android/launcher3/allapps/c;->Ol:I

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    const/4 v4, 0x1

    .line 217
    :cond_0
    iget-object v1, v1, Landroid/support/v7/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v4}, Landroid/view/View;->setActivated(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->On:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Oq:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V
    .locals 0

    .line 86
    invoke-virtual {p1, p0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter$b;)V

    return-void
.end method

.method public a(IILcom/android/launcher3/allapps/e$b;)Z
    .locals 2

    .line 96
    iget v0, p0, Lcom/android/launcher3/allapps/c;->Ol:I

    iget-object v1, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v1, v1, Lcom/android/launcher3/allapps/e$a;->position:I

    if-eq v0, v1, :cond_0

    .line 97
    iget-object v0, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    iput v0, p0, Lcom/android/launcher3/allapps/c;->Ol:I

    .line 98
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/allapps/c;->b(IILcom/android/launcher3/allapps/e$b;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hb()V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 168
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Ok:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c;->Ou:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 171
    iput-boolean v0, p0, Lcom/android/launcher3/allapps/c;->Oo:Z

    .line 172
    iput-boolean v0, p0, Lcom/android/launcher3/allapps/c;->Op:Z

    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    .line 174
    iput-object v0, p0, Lcom/android/launcher3/allapps/c;->On:Ljava/lang/String;

    const/4 v0, -0x1

    .line 175
    iput v0, p0, Lcom/android/launcher3/allapps/c;->Ol:I

    .line 177
    invoke-direct {p0}, Lcom/android/launcher3/allapps/c;->nO()V

    .line 178
    iget-object v0, p0, Lcom/android/launcher3/allapps/c;->Oq:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    return-void
.end method
