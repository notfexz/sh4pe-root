.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda246;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Ldev/verlari/relapse/MainActivity$Ask;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Ldev/verlari/relapse/MainActivity$Ask;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda246;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda246;->f$1:Ldev/verlari/relapse/MainActivity$Ask;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda246;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda246;->f$1:Ldev/verlari/relapse/MainActivity$Ask;

    invoke-static {v0, v1, p1, p2}, Ldev/verlari/relapse/MainActivity;->lambda$ask$188(Landroid/widget/EditText;Ldev/verlari/relapse/MainActivity$Ask;Landroid/content/DialogInterface;I)V

    return-void
.end method
