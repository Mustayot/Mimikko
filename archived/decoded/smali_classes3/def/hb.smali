.class public Ldef/hb;
.super Ljava/lang/Object;
.source "DumpTargetWrapper.java"


# instance fields
.field acg:Ldef/hf$b;

.field ach:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/hb;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/hb;->ach:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ldef/hb;-><init>()V

    .line 46
    invoke-virtual {p0, p1, p2}, Ldef/hb;->O(II)Ldef/hf$b;

    move-result-object p1

    iput-object p1, p0, Ldef/hb;->acg:Ldef/hf$b;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/aa;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ldef/hb;-><init>()V

    .line 51
    invoke-virtual {p0, p1}, Ldef/hb;->i(Lcom/android/launcher3/aa;)Ldef/hf$b;

    move-result-object p1

    iput-object p1, p0, Ldef/hb;->acg:Ldef/hf$b;

    return-void
.end method

.method public static a(Ldef/hf$b;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 106
    :cond_0
    iget v0, p0, Ldef/hf$b;->type:I

    packed-switch v0, :pswitch_data_0

    const-string p0, "UNKNOWN TARGET TYPE"

    return-object p0

    .line 110
    :pswitch_0
    iget v0, p0, Ldef/hf$b;->containerType:I

    const-class v1, Ldef/hf$a;

    invoke-static {v0, v1}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 111
    iget v1, p0, Ldef/hf$b;->containerType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " id="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hf$b;->afl:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 113
    :cond_1
    iget v1, p0, Ldef/hf$b;->containerType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " grid("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->afm:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hf$b;->afn:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0

    .line 108
    :pswitch_1
    invoke-static {p0}, Ldef/hb;->b(Ldef/hf$b;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Ldef/hf$b;)Ljava/lang/String;
    .locals 2

    .line 123
    iget v0, p0, Ldef/hf$b;->ze:I

    const-class v1, Ldef/hf$c;

    invoke-static {v0, v1}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 124
    iget-object v1, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", package="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    :cond_0
    iget-object v1, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", component="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 130
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", grid("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->afm:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->afn:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), span("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->spanX:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->spanY:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), pageIdx="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hf$b;->afl:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " user="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hf$b;->afq:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public O(II)Ldef/hf$b;
    .locals 2

    .line 95
    new-instance v0, Ldef/hf$b;

    invoke-direct {v0}, Ldef/hf$b;-><init>()V

    const/4 v1, 0x2

    .line 96
    iput v1, v0, Ldef/hf$b;->type:I

    .line 97
    iput p1, v0, Ldef/hf$b;->containerType:I

    .line 98
    iput p2, v0, Ldef/hf$b;->afl:I

    return-object v0
.end method

.method public a(Ldef/hb;)V
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/hb;->ach:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public i(Lcom/android/launcher3/aa;)Ldef/hf$b;
    .locals 3

    .line 74
    new-instance v0, Ldef/hf$b;

    invoke-direct {v0}, Ldef/hf$b;-><init>()V

    const/4 v1, 0x1

    .line 75
    iput v1, v0, Ldef/hf$b;->type:I

    .line 77
    iget p1, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const/4 v2, 0x6

    if-eq p1, v2, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x0

    .line 82
    iput p1, v0, Ldef/hf$b;->ze:I

    goto :goto_0

    .line 79
    :pswitch_1
    iput v1, v0, Ldef/hf$b;->ze:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    .line 88
    iput p1, v0, Ldef/hf$b;->ze:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    .line 85
    iput p1, v0, Ldef/hf$b;->ze:I

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public j(Lcom/android/launcher3/aa;)Ldef/hf$b;
    .locals 3

    .line 135
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    .line 136
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iput-object v1, v0, Ldef/hf$b;->afo:Ljava/lang/String;

    .line 137
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, ""

    goto :goto_1

    .line 138
    :cond_1
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_1
    iput-object v1, v0, Ldef/hf$b;->packageName:Ljava/lang/String;

    .line 139
    instance-of v0, p1, Lcom/android/launcher3/af;

    if-eqz v0, :cond_2

    .line 140
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    move-object v1, p1

    check-cast v1, Lcom/android/launcher3/af;

    iget-object v2, v1, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ldef/hf$b;->afo:Ljava/lang/String;

    .line 141
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget-object v1, v1, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/hf$b;->packageName:Ljava/lang/String;

    .line 144
    :cond_2
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget v1, p1, Lcom/android/launcher3/aa;->tN:I

    iput v1, v0, Ldef/hf$b;->afm:I

    .line 145
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget v1, p1, Lcom/android/launcher3/aa;->tO:I

    iput v1, v0, Ldef/hf$b;->afn:I

    .line 146
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget v1, p1, Lcom/android/launcher3/aa;->spanX:I

    iput v1, v0, Ldef/hf$b;->spanX:I

    .line 147
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget v1, p1, Lcom/android/launcher3/aa;->spanY:I

    iput v1, v0, Ldef/hf$b;->spanY:I

    .line 148
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput p1, v0, Ldef/hf$b;->afq:I

    .line 149
    iget-object p1, p0, Ldef/hb;->acg:Ldef/hf$b;

    return-object p1
.end method

.method public ra()Ldef/hf$b;
    .locals 1

    .line 55
    iget-object v0, p0, Ldef/hb;->acg:Ldef/hf$b;

    return-object v0
.end method

.method public rb()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/hf$b;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    iget-object v1, p0, Ldef/hb;->acg:Ldef/hf$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    iget-object v1, p0, Ldef/hb;->ach:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 66
    iget-object v1, p0, Ldef/hb;->ach:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/hb;

    .line 67
    invoke-virtual {v2}, Ldef/hb;->rb()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 69
    :cond_0
    iget-object v1, p0, Ldef/hb;->acg:Ldef/hf$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method
