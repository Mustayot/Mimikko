.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;
.super Ljava/lang/Object;
.source "MimikkoAllAppsFastScrollHelper.java"


# static fields
.field private static final Oi:I = 0x64

.field private static final Oj:I = 0xc8


# instance fields
.field Ol:I

.field Or:I

.field final Os:[I

.field Ot:Ljava/lang/Runnable;

.field private clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

.field private clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ol:I

    const/16 v0, 0xa

    .line 27
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Os:[I

    .line 33
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ot:Ljava/lang/Runnable;

    .line 47
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 48
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    return-object p0
.end method

.method private b(IILcom/android/launcher3/allapps/e$b;)V
    .locals 6

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 79
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->oe()Ljava/util/List;

    move-result-object v0

    .line 80
    iget-object v1, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v1, v1, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 81
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p3, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    .line 83
    invoke-virtual {p3, v1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->z(II)I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 84
    :goto_0
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Os:[I

    array-length p3, p3

    sub-int/2addr p2, p1

    int-to-float p1, p2

    .line 86
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    float-to-double v0, p1

    .line 87
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    int-to-float v4, p3

    div-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v4

    double-to-int v0, v0

    move v1, p2

    const/4 p2, 0x0

    :goto_1
    if-ge p2, p3, :cond_1

    .line 90
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Os:[I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, p1

    float-to-int v4, v4

    aput v4, v2, p2

    sub-int/2addr v1, v0

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 93
    :cond_1
    iput v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Or:I

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ot:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(IILcom/android/launcher3/allapps/e$b;)Z
    .locals 2

    .line 59
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ol:I

    iget-object v1, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v1, v1, Lcom/android/launcher3/allapps/e$a;->position:I

    if-eq v0, v1, :cond_0

    .line 60
    iget-object v0, p3, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v0, v0, Lcom/android/launcher3/allapps/e$a;->position:I

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ol:I

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->b(IILcom/android/launcher3/allapps/e$b;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hb()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->clH:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, -0x1

    .line 104
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ol:I

    return-void
.end method
