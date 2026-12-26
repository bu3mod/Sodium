.class public Landroid/view/textclassifier/TextSelection$Request$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;II)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setDefaultLocales(Landroid/os/LocaleList;)Landroid/view/textclassifier/TextSelection$Request$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/view/textclassifier/TextSelection$Request;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/TextSelection$Request;
    invoke-direct {v0}, Landroid/view/textclassifier/TextSelection$Request;-><init>()V
    return-object v0
.end method

.method public setIncludeTextClassification(Z)Landroid/view/textclassifier/TextSelection$Request$Builder;
    .locals 2
    return-object p0
.end method
