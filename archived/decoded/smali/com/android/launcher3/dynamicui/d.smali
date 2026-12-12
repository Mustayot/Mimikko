.class public Lcom/android/launcher3/dynamicui/d;
.super Ljava/lang/Object;
.source "WallpaperColorInfo.java"

# interfaces
.implements Lcom/android/launcher3/compat/z$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dynamicui/d$b;,
        Lcom/android/launcher3/dynamicui/d$a;
    }
.end annotation


# static fields
.field private static final Ss:Ljava/lang/Object;

.field private static final XI:I = -0x1

.field private static XJ:Lcom/android/launcher3/dynamicui/d;


# instance fields
.field private SZ:I

.field private final XK:Lcom/android/launcher3/compat/z;

.field private final XL:Lcom/android/launcher3/dynamicui/a;

.field private XM:I

.field private XN:Z

.field private XO:Lcom/android/launcher3/dynamicui/d$b;

.field private mIsDark:Z

.field private final mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/dynamicui/d$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/dynamicui/d;->Ss:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dynamicui/d;->mListeners:Ljava/util/ArrayList;

    .line 40
    invoke-static {p1}, Lcom/android/launcher3/compat/z;->aq(Landroid/content/Context;)Lcom/android/launcher3/compat/z;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dynamicui/d;->XK:Lcom/android/launcher3/compat/z;

    .line 41
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/d;->XK:Lcom/android/launcher3/compat/z;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/compat/z;->a(Lcom/android/launcher3/compat/z$a;)V

    .line 42
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/a;->at(Landroid/content/Context;)Lcom/android/launcher3/dynamicui/a;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dynamicui/d;->XL:Lcom/android/launcher3/dynamicui/a;

    .line 43
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/d;->XK:Lcom/android/launcher3/compat/z;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/compat/z;->aX(I)Lcom/android/launcher3/compat/y;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/dynamicui/d;->d(Lcom/android/launcher3/compat/y;)V

    return-void
.end method

.method public static az(Landroid/content/Context;)Lcom/android/launcher3/dynamicui/d;
    .locals 2

    .line 22
    sget-object v0, Lcom/android/launcher3/dynamicui/d;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 23
    :try_start_0
    sget-object v1, Lcom/android/launcher3/dynamicui/d;->XJ:Lcom/android/launcher3/dynamicui/d;

    if-nez v1, :cond_0

    .line 24
    new-instance v1, Lcom/android/launcher3/dynamicui/d;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/dynamicui/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/dynamicui/d;->XJ:Lcom/android/launcher3/dynamicui/d;

    .line 26
    :cond_0
    sget-object p0, Lcom/android/launcher3/dynamicui/d;->XJ:Lcom/android/launcher3/dynamicui/d;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 27
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private d(Lcom/android/launcher3/compat/y;)V
    .locals 3

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/d;->XL:Lcom/android/launcher3/dynamicui/a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dynamicui/a;->a(Lcom/android/launcher3/compat/y;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/dynamicui/d;->XM:I

    .line 76
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dynamicui/d;->SZ:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 78
    iput v0, p0, Lcom/android/launcher3/dynamicui/d;->XM:I

    .line 79
    iput v0, p0, Lcom/android/launcher3/dynamicui/d;->SZ:I

    :goto_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 82
    invoke-virtual {p1}, Lcom/android/launcher3/compat/y;->pc()I

    move-result v2

    and-int/2addr v2, v0

    if-lez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, p0, Lcom/android/launcher3/dynamicui/d;->XN:Z

    if-eqz p1, :cond_2

    .line 85
    invoke-virtual {p1}, Lcom/android/launcher3/compat/y;->pc()I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lcom/android/launcher3/dynamicui/d;->mIsDark:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/compat/y;I)V
    .locals 2

    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-eqz p2, :cond_2

    .line 65
    iget-boolean p2, p0, Lcom/android/launcher3/dynamicui/d;->mIsDark:Z

    .line 66
    iget-boolean v1, p0, Lcom/android/launcher3/dynamicui/d;->XN:Z

    .line 67
    invoke-direct {p0, p1}, Lcom/android/launcher3/dynamicui/d;->d(Lcom/android/launcher3/compat/y;)V

    .line 68
    iget-boolean p1, p0, Lcom/android/launcher3/dynamicui/d;->mIsDark:Z

    if-ne p2, p1, :cond_1

    iget-boolean p1, p0, Lcom/android/launcher3/dynamicui/d;->XN:Z

    if-eq v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/dynamicui/d;->notifyChange(Z)V

    :cond_2
    return-void
.end method

.method public a(Lcom/android/launcher3/dynamicui/d$a;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/d;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/dynamicui/d$b;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/launcher3/dynamicui/d;->XO:Lcom/android/launcher3/dynamicui/d$b;

    return-void
.end method

.method public b(Lcom/android/launcher3/dynamicui/d$a;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/d;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public notifyChange(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 103
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/d;->XO:Lcom/android/launcher3/dynamicui/d$b;

    if-eqz p1, :cond_1

    .line 104
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/d;->XO:Lcom/android/launcher3/dynamicui/d$b;

    invoke-interface {p1}, Lcom/android/launcher3/dynamicui/d$b;->iS()V

    goto :goto_1

    .line 107
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/d;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dynamicui/d$a;

    .line 108
    invoke-interface {v0, p0}, Lcom/android/launcher3/dynamicui/d$a;->onExtractedColorsChanged(Lcom/android/launcher3/dynamicui/d;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public pO()I
    .locals 1

    .line 47
    iget v0, p0, Lcom/android/launcher3/dynamicui/d;->XM:I

    return v0
.end method

.method public pP()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/android/launcher3/dynamicui/d;->mIsDark:Z

    return v0
.end method

.method public pQ()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/android/launcher3/dynamicui/d;->XN:Z

    return v0
.end method

.method public pa()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/android/launcher3/dynamicui/d;->SZ:I

    return v0
.end method
