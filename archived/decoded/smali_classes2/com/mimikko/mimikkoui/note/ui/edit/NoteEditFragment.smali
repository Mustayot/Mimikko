.class public Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;
.super Lcom/mimikko/mimikkoui/note/base/BaseFragment;
.source "NoteEditFragment.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;
.implements Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;
    }
.end annotation


# static fields
.field private static final NO_ID:I = -0x1

.field private static final TAG:Ljava/lang/String; = "NoteEditFragment"

.field private static final czU:Ljava/lang/String; = "android"


# instance fields
.field private cAa:Landroid/widget/ImageView;

.field private cAb:Landroid/widget/ImageView;

.field private cAc:Landroid/widget/ImageView;

.field private cAd:Landroid/widget/ImageView;

.field private cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

.field private cAf:Landroid/widget/LinearLayout;

.field private cAg:Landroid/widget/LinearLayout;

.field private cAh:Landroid/widget/ImageView;

.field private cAi:Landroid/widget/TextView;

.field private cAj:Landroid/widget/FrameLayout;

.field private cAk:Z

.field private cAl:Z

.field private czV:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

.field private czW:Ldef/bbc;

.field private czX:Ldef/bat;

.field private czY:Ldef/bau;

.field private czZ:Ldef/bau;

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAk:Z

    .line 63
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAl:Z

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)I
    .locals 1

    .line 294
    sget-object v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$2;->cAo:[I

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    const/4 p1, -0x1

    goto :goto_0

    .line 302
    :pswitch_0
    sget p1, Ldef/bbe$h;->ic_note_editor_align_right:I

    goto :goto_0

    .line 299
    :pswitch_1
    sget p1, Ldef/bbe$h;->ic_note_editor_align_center:I

    goto :goto_0

    .line 296
    :pswitch_2
    sget p1, Ldef/bbe$h;->ic_note_editor_align_left:I

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAj:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private a(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;Z)V
    .locals 2

    .line 191
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czV:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 192
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAb:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    if-eqz p2, :cond_0

    .line 194
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object p2

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$IoGrm5i9g-UJ50N3NMadnjedal0;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$IoGrm5i9g-UJ50N3NMadnjedal0;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V

    invoke-virtual {p2, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->p(IZ)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;Z)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;Z)V

    return-void
.end method

.method private synthetic aoA()V
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apI()V

    return-void
.end method

.method private synthetic aoB()V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apI()V

    return-void
.end method

.method private aow()V
    .locals 7

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "key_note_id"

    const-wide/16 v2, -0x1

    .line 116
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    const-string v1, "key_note_parent_id"

    .line 117
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    const-string v2, "NoteEditFragment"

    .line 118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onInitData... id = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", parentId = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v2, -0xb

    cmp-long v6, v4, v2

    if-nez v6, :cond_0

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, v4, v5}, Ldef/bbb;->e(Landroid/content/Context;J)Ldef/bau;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    goto :goto_1

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v6, v4, v2

    if-ltz v6, :cond_1

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czX:Ldef/bat;

    invoke-virtual {v0, v4, v5}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czX:Ldef/bat;

    invoke-virtual {v2, v0, v1}, Ldef/bat;->cm(J)Ldef/bau;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    .line 125
    :goto_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    if-nez v0, :cond_2

    const-string v0, "NoteEditFragment"

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "processNoteModel mNoteData is null, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->finish()V

    return-void

    .line 131
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAi:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->title:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget v1, Ldef/bbe$o;->text_note_edit_title:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->title:Ljava/lang/String;

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v0, v0, Ldef/bau;->content:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0}, Ldef/bbc;->apE()V

    .line 136
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAk:Z

    goto :goto_3

    .line 138
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->content:Ljava/lang/String;

    new-instance v3, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$aWjxVZxwlqrNT-Q6BYTrVYo9uEU;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$aWjxVZxwlqrNT-Q6BYTrVYo9uEU;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V

    invoke-virtual {v0, v2, v3}, Ldef/bbc;->a(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAg:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAg:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    invoke-virtual {v0}, Ldef/bau;->canWrite()Z

    move-result v0

    if-nez v0, :cond_5

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0}, Ldef/bbc;->apF()V

    .line 148
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->e(Ldef/bau;)Ldef/bau;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czZ:Ldef/bau;

    const-string v0, "NoteEditFragment"

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInitData... contents = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->content:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", title = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czV:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-void
.end method

.method private aox()V
    .locals 3

    .line 277
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czV:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    .line 278
    sget-object v1, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$2;->cAo:[I

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 286
    :pswitch_0
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    goto :goto_0

    .line 283
    :pswitch_1
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYRIGHT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    goto :goto_0

    .line 280
    :pswitch_2
    sget-object v0, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYCENTER:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    :goto_0
    const/4 v1, 0x1

    .line 289
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private synthetic aoz()V
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextColorsStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 344
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apG()V

    return-void

    .line 348
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextSizeStatus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 349
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apH()V

    return-void

    :cond_1
    return-void
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0, p1}, Ldef/bbc;->c(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->o(IZ)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAk:Z

    return p0
.end method

.method private bH(Landroid/view/View;)V
    .locals 1

    .line 86
    sget v0, Ldef/bbe$i;->layout_note_editor_toolbar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

    .line 87
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->getToolbarBackView()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAh:Landroid/widget/ImageView;

    .line 88
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->getToolbarTitleView()Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAi:Landroid/widget/TextView;

    return-void
.end method

.method private e(Ldef/bau;)Ldef/bau;
    .locals 0

    .line 309
    invoke-virtual {p1}, Ldef/bau;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bau;

    return-object p1
.end method

.method private eg(Z)V
    .locals 3

    const-string v0, "NoteEditFragment"

    .line 232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFocusChanged = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAf:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    invoke-virtual {v0}, Ldef/bau;->canWrite()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    .line 239
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAf:Landroid/widget/LinearLayout;

    invoke-static {p1}, Ldef/baw;->bK(Landroid/view/View;)V

    goto :goto_0

    .line 242
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAf:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$kBQL5XEHDp9WpmeBM7QIFZw9yxY;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$kBQL5XEHDp9WpmeBM7QIFZw9yxY;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V

    invoke-static {p1, v0}, Ldef/baw;->b(Landroid/view/View;Ldef/baw$a;)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private finish()V
    .locals 1

    .line 336
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 337
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method private static synthetic gS(Ljava/lang/String;)V
    .locals 1

    const-string p0, "NoteEditFragment"

    const-string v0, "getStuff onReceiveValue"

    .line 324
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic gT(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    .line 139
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAk:Z

    return-void
.end method

.method private synthetic h(Landroid/view/View;Z)V
    .locals 0

    .line 158
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->eg(Z)V

    return-void
.end method

.method public static synthetic lambda$-8fTGSXPIHX1j56ATrmgR--M1BM(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->q(IZ)V

    return-void
.end method

.method public static synthetic lambda$2rVhImyKoIf1kA7evRhhdVZtGj4(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aoz()V

    return-void
.end method

.method public static synthetic lambda$IMANsJ6wRlxNAM_tCPcFMBSFyvI(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->r(IZ)V

    return-void
.end method

.method public static synthetic lambda$IoGrm5i9g-UJ50N3NMadnjedal0(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->b(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V

    return-void
.end method

.method public static synthetic lambda$ODBw0pMUKbXdfbExPmuxGYqkiRo(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aoA()V

    return-void
.end method

.method public static synthetic lambda$_jHTpbronydmoR3MqOusM84SdqY(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->gS(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$aWjxVZxwlqrNT-Q6BYTrVYo9uEU(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->gT(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$kBQL5XEHDp9WpmeBM7QIFZw9yxY(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aoB()V

    return-void
.end method

.method public static synthetic lambda$pHu9GermZbdFoXYdC12Vaq1I0Z8(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->h(Landroid/view/View;Z)V

    return-void
.end method

.method private o(IZ)V
    .locals 2

    .line 202
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$IMANsJ6wRlxNAM_tCPcFMBSFyvI;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$IMANsJ6wRlxNAM_tCPcFMBSFyvI;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private p(IZ)V
    .locals 2

    .line 206
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$-8fTGSXPIHX1j56ATrmgR--M1BM;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$-8fTGSXPIHX1j56ATrmgR--M1BM;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic q(IZ)V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->setSelectedTextSize(IZ)V

    return-void
.end method

.method private synthetic r(IZ)V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->setSelectedTextColor(IZ)V

    return-void
.end method


# virtual methods
.method protected aca()V
    .locals 4

    const-string v0, "NoteEditFragment#onInitData"

    .line 94
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 95
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czX:Ldef/bat;

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bay;->eQ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czX:Ldef/bat;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v0

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v0, v0, Ldef/bav;->czw:Landroid/net/Uri;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAg:Landroid/widget/LinearLayout;

    const/16 v3, 0xa

    invoke-static {v1, v0, v2, v3}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/view/View;I)V

    .line 102
    new-instance v0, Ldef/bbc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mWebView:Landroid/webkit/WebView;

    invoke-direct {v0, v1}, Ldef/bbc;-><init>(Landroid/webkit/WebView;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    .line 104
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aow()V

    .line 106
    sget-boolean v0, Ldef/bas;->cyK:Z

    if-nez v0, :cond_0

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAd:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    const-string v0, "NoteEditFragment#onInitData"

    .line 110
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method protected acf()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "JavascriptInterface"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$pHu9GermZbdFoXYdC12Vaq1I0Z8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$pHu9GermZbdFoXYdC12Vaq1I0Z8;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czZ:Ldef/bau;

    invoke-direct {v1, p0, p0, v2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Ldef/bau;)V

    const-string v2, "android"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAa:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAb:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAc:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAd:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAh:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->setOnTextColorChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;)V

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->setOnTextSizeChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;)V

    .line 173
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$g;->note_editor_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 174
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;I)V

    invoke-static {v1, v2}, Ldef/bba;->a(Landroid/app/Activity;Ldef/bba$a;)V

    return-void
.end method

.method public aoy()V
    .locals 2

    .line 342
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$2rVhImyKoIf1kA7evRhhdVZtGj4;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$2rVhImyKoIf1kA7evRhhdVZtGj4;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->bH(Landroid/view/View;)V

    .line 73
    sget v0, Ldef/bbe$i;->webview_editor:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mWebView:Landroid/webkit/WebView;

    .line 74
    sget v0, Ldef/bbe$i;->layout_note_edit_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAg:Landroid/widget/LinearLayout;

    .line 75
    sget v0, Ldef/bbe$i;->layout_function_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAf:Landroid/widget/LinearLayout;

    .line 76
    sget v0, Ldef/bbe$i;->layout_controller:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    .line 77
    sget v0, Ldef/bbe$i;->layout_note_edit_top_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAj:Landroid/widget/FrameLayout;

    .line 79
    sget v0, Ldef/bbe$i;->iv_editor_text_color:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAa:Landroid/widget/ImageView;

    .line 80
    sget v0, Ldef/bbe$i;->iv_editor_text_align:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAb:Landroid/widget/ImageView;

    .line 81
    sget v0, Ldef/bbe$i;->iv_editor_text_size:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAc:Landroid/widget/ImageView;

    .line 82
    sget v0, Ldef/bbe$i;->iv_editor_todo:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAd:Landroid/widget/ImageView;

    return-void
.end method

.method public gR(Ljava/lang/String;)V
    .locals 3

    .line 248
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteEditFragment"

    .line 249
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTextChanged contents = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    if-nez v0, :cond_1

    return-void

    .line 254
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czY:Ldef/bau;

    iput-object p1, v0, Ldef/bau;->content:Ljava/lang/String;

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$ODBw0pMUKbXdfbExPmuxGYqkiRo;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$ODBw0pMUKbXdfbExPmuxGYqkiRo;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 67
    sget v0, Ldef/bbe$l;->fragment_note_editor:I

    return v0
.end method

.method public md(I)V
    .locals 3

    const-string v0, "NoteEditFragment"

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onTextColorChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    if-nez v0, :cond_0

    return-void

    .line 264
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0, p1}, Ldef/bbc;->mo(I)V

    return-void
.end method

.method public me(I)V
    .locals 3

    const-string v0, "NoteEditFragment"

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onTextSizeChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    if-nez v0, :cond_0

    return-void

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0, p1}, Ldef/bbc;->mp(I)V

    return-void
.end method

.method public notifyWhetherIsEditingTodo(Z)V
    .locals 0

    .line 370
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAl:Z

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 329
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aoy()V

    .line 331
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->finish()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAa:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apJ()V

    goto :goto_0

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAd:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0}, Ldef/bbc;->apD()V

    goto :goto_0

    .line 215
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAh:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_2

    .line 217
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->finish()V

    .line 222
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAl:Z

    if-nez v0, :cond_4

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAb:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_3

    .line 224
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aox()V

    goto :goto_1

    .line 225
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAc:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_4

    .line 226
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->cAe:Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apK()V

    :cond_4
    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 361
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteEditFragment"

    const-string v1, "NoteEdit - onDestroy"

    .line 362
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    invoke-virtual {v0}, Ldef/bbc;->clear()V

    .line 365
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 3

    .line 314
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onPause()V

    .line 316
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteEditFragment"

    const-string v1, "NoteEdit - onPause"

    .line 317
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    if-nez v0, :cond_1

    return-void

    .line 323
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->czW:Ldef/bbc;

    const-string v1, "getStuff();"

    sget-object v2, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$_jHTpbronydmoR3MqOusM84SdqY;->INSTANCE:Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$_jHTpbronydmoR3MqOusM84SdqY;

    invoke-virtual {v0, v1, v2}, Ldef/bbc;->c(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public showSoftInput()V
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->mWebView:Landroid/webkit/WebView;

    invoke-static {v0}, Ldef/bgx;->bY(Landroid/view/View;)V

    return-void
.end method
