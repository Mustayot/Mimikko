.class public Lcom/mimikko/mimikkoui/photo_process/album/ui/c;
.super Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
.source "AlbumNullFragment.java"


# static fields
.field private static final cGc:Ljava/lang/String; = "KEY_OUTPUT_IMAGE_PATH"


# instance fields
.field private cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

.field private cEf:I
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x0L
        to = 0x1L
    .end annotation
.end field

.field private cEg:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field private cEh:J
    .annotation build Landroid/support/annotation/IntRange;
        from = 0x1L
        to = 0x7fffffffffffffffL
    .end annotation
.end field

.field private cEi:Z

.field private cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cFb:I

.field private cGd:Landroid/support/v7/widget/AppCompatButton;

.field private cGe:Landroid/support/v7/widget/AppCompatButton;

.field private cGf:Landroid/view/View$OnClickListener;

.field private mToolbar:Landroid/support/v7/widget/Toolbar;

.field private mTvMessage:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;-><init>()V

    const/4 v0, 0x1

    .line 70
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEf:I

    .line 181
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGf:Landroid/view/View$OnClickListener;

    .line 202
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)Lcom/mimikko/mimikkoui/photo_process/album/a;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cFX:Lcom/mimikko/mimikkoui/photo_process/album/a;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;ILandroid/os/Bundle;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method private aqM()V
    .locals 5

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStatusBarColor()I

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Ldef/bbg$g;->ic_photo_action_bar_back:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getStyle()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity;->aqN()Z

    .line 123
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Ldef/bbg$e;->album_FontDark:I

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/Toolbar;->setTitleTextColor(I)V

    .line 124
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Ldef/bbg$e;->album_FontDark:I

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/support/v7/widget/Toolbar;->setSubtitleTextColor(I)V

    .line 126
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v3, Ldef/bbg$e;->album_IconDark:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bcv;->a(Landroid/graphics/drawable/Drawable;I)V

    .line 127
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->y(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 130
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->y(Landroid/graphics/drawable/Drawable;)V

    .line 133
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqq()I

    move-result v0

    .line 134
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/Toolbar;->setBackgroundColor(I)V

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 137
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cFb:I

    const/16 v1, 0x8

    packed-switch v0, :pswitch_data_0

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mTvMessage:Landroid/widget/TextView;

    sget v3, Ldef/bbg$n;->album_not_found_album:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 144
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mTvMessage:Landroid/widget/TextView;

    sget v3, Ldef/bbg$n;->album_not_found_video:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setVisibility(I)V

    goto :goto_1

    .line 139
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mTvMessage:Landroid/widget/TextView;

    sget v3, Ldef/bbg$n;->album_not_found_image:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setVisibility(I)V

    .line 155
    :goto_1
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEi:Z

    if-eqz v0, :cond_1

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;->aqt()Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->aqw()Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 158
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v3, v1}, Landroid/support/v7/widget/AppCompatButton;->setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 159
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v3, v1}, Landroid/support/v7/widget/AppCompatButton;->setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 160
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget$ButtonStyle;->aqv()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0}, Landroid/support/v7/widget/AppCompatButton;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 162
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Ldef/bbg$e;->album_IconDark:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v2}, Ldef/bcv;->a(Landroid/graphics/drawable/Drawable;I)V

    .line 163
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v3, v3}, Landroid/support/v7/widget/AppCompatButton;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0}, Landroid/support/v7/widget/AppCompatButton;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v0, v0, v1

    .line 166
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbg$e;->album_IconDark:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bcv;->a(Landroid/graphics/drawable/Drawable;I)V

    .line 167
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v1, v0, v3, v3, v3}, Landroid/support/v7/widget/AppCompatButton;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbg$e;->album_FontDark:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setTextColor(I)V

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbg$e;->album_FontDark:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setTextColor(I)V

    goto :goto_2

    .line 173
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setVisibility(I)V

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatButton;->setVisibility(I)V

    :cond_2
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)J
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEh:J

    return-wide v0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)J
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEg:J

    return-wide v0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEf:I

    return p0
.end method

.method public static p(Landroid/os/Bundle;)Ljava/lang/String;
    .locals 1

    const-string v0, "KEY_OUTPUT_IMAGE_PATH"

    .line 55
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 5
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 99
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onActivityCreated(Landroid/os/Bundle;)V

    .line 100
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "KEY_INPUT_WIDGET"

    .line 101
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEb:Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    const-string v0, "KEY_INPUT_FUNCTION"

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cFb:I

    const-string v0, "KEY_INPUT_ALLOW_CAMERA"

    .line 104
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEi:Z

    const-string v0, "KEY_INPUT_CAMERA_QUALITY"

    const/4 v1, 0x1

    .line 106
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEf:I

    const-string v0, "KEY_INPUT_CAMERA_DURATION"

    const-wide v1, 0x7fffffffffffffffL

    .line 107
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEg:J

    const-string v0, "KEY_INPUT_CAMERA_BYTES"

    .line 108
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cEh:J

    .line 110
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->aqM()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 80
    sget p3, Ldef/bbg$k;->album_fragment_null:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 86
    sget p2, Ldef/bbg$h;->toolbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/Toolbar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    .line 87
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->a(Landroid/support/v7/widget/Toolbar;)V

    .line 89
    sget p2, Ldef/bbg$h;->tv_message:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->mTvMessage:Landroid/widget/TextView;

    .line 90
    sget p2, Ldef/bbg$h;->btn_camera_image:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/AppCompatButton;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    .line 91
    sget p2, Ldef/bbg$h;->btn_camera_video:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/AppCompatButton;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    .line 93
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGd:Landroid/support/v7/widget/AppCompatButton;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGf:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGe:Landroid/support/v7/widget/AppCompatButton;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->cGf:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
