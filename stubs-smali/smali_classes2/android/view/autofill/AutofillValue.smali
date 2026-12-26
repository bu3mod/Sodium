.class public Landroid/view/autofill/AutofillValue;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isText()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getTextValue()Ljava/lang/CharSequence;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getToggleValue()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;
    .locals 2
    new-instance v0, Landroid/view/autofill/AutofillValue;
    invoke-direct {v0}, Landroid/view/autofill/AutofillValue;-><init>()V
    return-object v0
.end method

.method public static forList(I)Landroid/view/autofill/AutofillValue;
    .locals 2
    new-instance v0, Landroid/view/autofill/AutofillValue;
    invoke-direct {v0}, Landroid/view/autofill/AutofillValue;-><init>()V
    return-object v0
.end method

.method public isList()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public isDate()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public isToggle()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static forToggle(Z)Landroid/view/autofill/AutofillValue;
    .locals 2
    new-instance v0, Landroid/view/autofill/AutofillValue;
    invoke-direct {v0}, Landroid/view/autofill/AutofillValue;-><init>()V
    return-object v0
.end method

.method public hashCode()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getListValue()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
