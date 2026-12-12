.class public Ldef/axs;
.super Ljava/lang/Object;
.source "NoteTaskUtils.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final TAG:Ljava/lang/String; = "NoteTaskUtils"

.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final bXS:I = 0x1

.field public static final bXT:I = 0x2

.field public static final bXU:I = 0x3

.field public static final bXV:I = 0x4

.field public static final bXW:I = 0x5

.field public static final bXX:I = 0x6


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->TASK_NOTE:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 156
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "NoteTaskUtils"

    const-string v0, "checkAndTipNoteStep5: "

    .line 159
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    const/high16 v0, 0x43350000    # 181.0f

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x2

    const/4 v0, 0x5

    .line 162
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->guide_imge_long_click:I

    const/16 v1, 0x14

    const/4 v2, 0x0

    .line 163
    invoke-virtual {p2, v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 p2, 0x0

    .line 165
    invoke-virtual {p1, p2, v2, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_05:I

    const/16 v0, 0x90

    const/high16 v1, 0x42000000    # 32.0f

    .line 166
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, p2, v0, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 167
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 149
    invoke-static {p0, p1, p2}, Ldef/axs;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)Z
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 83
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 84
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 85
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "NoteTaskUtils"

    const-string v4, "checkAndTipNoteStep2: "

    .line 88
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object p1

    sget v3, Lcom/mimikko/mimikkoui/fetaure_note/c$i;->menu_letter:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 90
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 91
    invoke-virtual {p1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 p1, 0x40800000    # 4.0f

    .line 92
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v3, v4, p1}, Landroid/graphics/Rect;->inset(II)V

    const/high16 p1, 0x40e00000    # 7.0f

    .line 94
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 93
    invoke-static {p0, v3, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 96
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 97
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v2, 0x8

    .line 98
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 99
    invoke-virtual {v0, p1, v2, v4, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->guide_imge_click:I

    const/16 v2, 0x4080

    const/high16 v3, -0x3f800000    # -4.0f

    .line 100
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_02:I

    const/16 v2, 0x82

    const/high16 v3, 0x41a00000    # 20.0f

    .line 102
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 101
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 103
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v1

    :cond_2
    :goto_1
    return v1
.end method

.method public static b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 131
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 132
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 133
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "NoteTaskUtils"

    const-string v3, "checkAndTipNoteStep4: "

    .line 136
    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object v1

    sget v3, Lcom/mimikko/mimikkoui/fetaure_note/c$i;->fab_menu_add:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 138
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 139
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 140
    invoke-static {v1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 142
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 143
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v2, 0x9

    iget v4, v3, Landroid/graphics/Rect;->left:I

    .line 145
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v5

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v3

    .line 144
    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->guide_task_arrow_to_bottom:I

    const/16 v2, 0x4040

    const/high16 v3, 0x41200000    # 10.0f

    .line 146
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_04:I

    const/16 v2, 0x42

    const/high16 v3, 0x42200000    # 40.0f

    .line 147
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axs$iQTEL5ZSBaxwW3MiMjQnSNyaKtM;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$axs$iQTEL5ZSBaxwW3MiMjQnSNyaKtM;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)V

    .line 148
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static b(Landroid/app/Activity;Landroid/app/Dialog;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/app/Dialog;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 109
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 110
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v3, "NoteTaskUtils"

    const-string v4, "checkAndTipNoteStep3: "

    .line 114
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Dialog;)Landroid/util/Pair;

    move-result-object v3

    .line 116
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Rect;

    .line 117
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/drawable/Drawable;

    .line 119
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 120
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v2, 0x8

    .line 121
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 122
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->c(Landroid/view/Window;)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v0, 0x5

    iget v2, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 123
    invoke-virtual {p1, v3, v0, v2, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_03:I

    const/16 v2, 0x90

    const/high16 v3, 0x41a00000    # 20.0f

    .line 124
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 125
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return v1
.end method

.method public static c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 173
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 174
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 175
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "NoteTaskUtils"

    const-string v1, "checkAndTipNoteStep6: "

    .line 178
    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-static {p0}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p1

    .line 180
    sget v1, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->guide_task_swipe_click_left:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 182
    iget v3, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    .line 183
    iget p1, p1, Landroid/graphics/Point;->y:I

    const/high16 v4, 0x43350000    # 181.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr p1, v4

    div-int/lit8 p1, p1, 0x2

    .line 185
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 186
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    .line 187
    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_06:I

    const/16 v1, 0x90

    const/4 v2, 0x0

    const/high16 v3, 0x42000000    # 32.0f

    .line 188
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 189
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static synthetic lambda$iQTEL5ZSBaxwW3MiMjQnSNyaKtM(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/axs;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static v(Landroid/app/Activity;)Z
    .locals 9
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 48
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v3, "NoteTaskUtils"

    const-string v4, "checkAndTipNoteStep1: "

    .line 52
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-static {p0}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v3

    const/high16 v4, 0x42700000    # 60.0f

    .line 54
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 55
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 56
    invoke-static {p0}, Ldef/bhm;->gs(Landroid/content/Context;)I

    move-result v6

    add-int/2addr v4, v6

    .line 57
    sget v6, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->bg_guide_note_swip_out:I

    invoke-static {p0, v6}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/GradientDrawable;

    .line 61
    iget v7, v3, Landroid/graphics/Point;->x:I

    div-int/lit8 v7, v7, 0x2

    iget v8, v3, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v5

    sub-int/2addr v8, v4

    invoke-virtual {v6, v1, v1, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 62
    iget v7, v3, Landroid/graphics/Point;->x:I

    div-int/lit8 v7, v7, 0x2

    iget v8, v3, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v5

    sub-int/2addr v8, v4

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 64
    sget v4, Lcom/mimikko/mimikkoui/fetaure_note/c$h;->guide_task_swip_click_right:I

    invoke-static {p0, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 66
    iget v7, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v8

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 67
    iget v3, v3, Landroid/graphics/Point;->y:I

    const/high16 v8, 0x43350000    # 181.0f

    invoke-static {p0, v8}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v8

    sub-int/2addr v3, v8

    div-int/lit8 v3, v3, 0x2

    .line 69
    new-instance v8, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v8, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 70
    invoke-virtual {v8, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    .line 71
    invoke-virtual {v0, v6, v2, v1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x6

    .line 72
    invoke-virtual {v0, v4, v2, v7, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v2, Lcom/mimikko/mimikkoui/fetaure_note/c$o;->guide_tip_note_01:I

    const/16 v3, 0x90

    const/high16 v4, 0x42000000    # 32.0f

    .line 74
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 73
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 75
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return v1
.end method

.method public static w(Landroid/app/Activity;)V
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 195
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axs;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1, p0}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method
