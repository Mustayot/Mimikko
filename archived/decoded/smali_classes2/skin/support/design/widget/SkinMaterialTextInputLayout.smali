.class public Lskin/support/design/widget/SkinMaterialTextInputLayout;
.super Landroid/support/design/widget/TextInputLayout;
.source "SkinMaterialTextInputLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private ehE:I

.field private ehF:I

.field private ehG:I

.field private ehH:I

.field private ehI:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehE:I

    .line 30
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    .line 31
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    .line 32
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    .line 33
    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehI:I

    .line 45
    new-instance v1, Lskin/support/widget/a;

    invoke-direct {v1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->cnK:Lskin/support/widget/a;

    .line 46
    iget-object v1, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 48
    sget-object v1, Ldef/cma$m;->TextInputLayout:[I

    sget v2, Ldef/cma$l;->Widget_Design_TextInputLayout:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 49
    sget p2, Ldef/cma$m;->TextInputLayout_android_textColorHint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 50
    sget p2, Ldef/cma$m;->TextInputLayout_android_textColorHint:I

    .line 51
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    iput p2, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehI:I

    .line 52
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bch()V

    .line 55
    :cond_0
    sget p2, Ldef/cma$m;->TextInputLayout_errorTextAppearance:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 56
    invoke-direct {p0, p2}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->to(I)V

    .line 57
    sget p2, Ldef/cma$m;->TextInputLayout_counterTextAppearance:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    .line 58
    invoke-direct {p0, p2}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->tn(I)V

    .line 59
    sget p2, Ldef/cma$m;->TextInputLayout_passwordToggleDrawable:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehE:I

    .line 60
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private bcf()V
    .locals 3

    .line 83
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    .line 84
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    if-eqz v0, :cond_0

    .line 85
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getCounterView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    invoke-static {v1, v2}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->updateEditTextBackground()V

    :cond_0
    return-void
.end method

.method private bcg()V
    .locals 3

    .line 131
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    .line 132
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    if-eqz v0, :cond_0

    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    sget v1, Ldef/cma$e;->design_error:I

    if-eq v0, v1, :cond_0

    .line 133
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getErrorView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    invoke-static {v1, v2}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->updateEditTextBackground()V

    :cond_0
    return-void
.end method

.method private bch()V
    .locals 2

    .line 174
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    .line 175
    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    if-eqz v0, :cond_0

    iget v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    sget v1, Ldef/cma$e;->abc_hint_foreground_material_light:I

    if-eq v0, v1, :cond_0

    .line 176
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehH:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-direct {p0, v0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->setFocusedTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_1

    .line 177
    :cond_0
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 179
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    instance-of v1, v1, Lskin/support/widget/SkinCompatEditText;

    if-eqz v1, :cond_1

    .line 180
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    check-cast v0, Lskin/support/widget/SkinCompatEditText;

    invoke-virtual {v0}, Lskin/support/widget/SkinCompatEditText;->getTextColorResId()I

    move-result v0

    goto :goto_0

    .line 181
    :cond_1
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    instance-of v1, v1, Lskin/support/design/widget/SkinMaterialTextInputEditText;

    if-eqz v1, :cond_2

    .line 182
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    check-cast v0, Lskin/support/design/widget/SkinMaterialTextInputEditText;

    invoke-virtual {v0}, Lskin/support/design/widget/SkinMaterialTextInputEditText;->getTextColorResId()I

    move-result v0

    .line 184
    :cond_2
    :goto_0
    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 186
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 187
    invoke-direct {p0, v0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->setFocusedTextColor(Landroid/content/res/ColorStateList;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private bci()V
    .locals 6

    .line 205
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "updateLabelState"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 206
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 207
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private getCounterView()Landroid/widget/TextView;
    .locals 2

    .line 96
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "mCounterView"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 97
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 98
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method private getErrorView()Landroid/widget/TextView;
    .locals 2

    .line 143
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "mErrorView"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 144
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 145
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method private setDefaultTextColor(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 164
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "mDefaultTextColor"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 165
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 166
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 167
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bci()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 169
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private setFocusedTextColor(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 194
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "mFocusedTextColor"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 196
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 197
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bci()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 199
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private tn(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StyleRes;
        .end annotation
    .end param

    if-eqz p1, :cond_1

    .line 65
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 66
    sget v0, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    sget v0, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehF:I

    .line 69
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 71
    :cond_1
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcf()V

    return-void
.end method

.method private to(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/StyleRes;
        .end annotation
    .end param

    if-eqz p1, :cond_1

    .line 113
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 114
    sget v0, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    sget v0, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->ehG:I

    .line 117
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 119
    :cond_1
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcg()V

    return-void
.end method

.method private updateEditTextBackground()V
    .locals 4

    .line 154
    :try_start_0
    const-class v0, Landroid/support/design/widget/TextInputLayout;

    const-string v1, "updateEditTextBackground"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    .line 155
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 156
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 158
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 215
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcg()V

    .line 216
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcf()V

    .line 217
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bch()V

    .line 218
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialTextInputLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setCounterEnabled(Z)V
    .locals 0

    .line 76
    invoke-super {p0, p1}, Landroid/support/design/widget/TextInputLayout;->setCounterEnabled(Z)V

    if-eqz p1, :cond_0

    .line 78
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcf()V

    :cond_0
    return-void
.end method

.method public setErrorEnabled(Z)V
    .locals 0

    .line 124
    invoke-super {p0, p1}, Landroid/support/design/widget/TextInputLayout;->setErrorEnabled(Z)V

    if-eqz p1, :cond_0

    .line 126
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->bcg()V

    :cond_0
    return-void
.end method

.method public setErrorTextAppearance(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/StyleRes;
        .end annotation
    .end param

    .line 107
    invoke-super {p0, p1}, Landroid/support/design/widget/TextInputLayout;->setErrorTextAppearance(I)V

    .line 108
    invoke-direct {p0, p1}, Lskin/support/design/widget/SkinMaterialTextInputLayout;->to(I)V

    return-void
.end method
