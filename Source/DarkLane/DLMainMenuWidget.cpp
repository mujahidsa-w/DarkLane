#include "DLMainMenuWidget.h"

#include "Blueprint/WidgetTree.h"
#include "Components/Border.h"
#include "Components/Button.h"
#include "Components/Overlay.h"
#include "Components/OverlaySlot.h"
#include "Components/SizeBox.h"
#include "Components/TextBlock.h"
#include "Components/VerticalBox.h"
#include "Components/VerticalBoxSlot.h"

void UDLMainMenuWidget::NativeOnInitialized()
{
    Super::NativeOnInitialized();

    if (!WidgetTree)
    {
        return;
    }

    UOverlay* Root = WidgetTree->ConstructWidget<UOverlay>(UOverlay::StaticClass(), TEXT("LobbyRoot"));
    WidgetTree->RootWidget = Root;

    UBorder* Backdrop = WidgetTree->ConstructWidget<UBorder>(UBorder::StaticClass(), TEXT("Backdrop"));
    Backdrop->SetBrushColor(FLinearColor(0.012f, 0.016f, 0.022f, 1.0f));
    Root->AddChildToOverlay(Backdrop);

    UBorder* Panel = WidgetTree->ConstructWidget<UBorder>(UBorder::StaticClass(), TEXT("MainPanel"));
    Panel->SetPadding(FMargin(34.0f, 30.0f));
    Panel->SetBrushColor(FLinearColor(0.035f, 0.043f, 0.055f, 0.97f));
    USizeBox* PanelSize = WidgetTree->ConstructWidget<USizeBox>(USizeBox::StaticClass(), TEXT("PanelSize"));
    PanelSize->SetWidthOverride(420.0f);
    PanelSize->SetMinDesiredWidth(320.0f);
    PanelSize->SetContent(Panel);
    UOverlaySlot* PanelSlot = Root->AddChildToOverlay(PanelSize);
    PanelSlot->SetHorizontalAlignment(HAlign_Center);
    PanelSlot->SetVerticalAlignment(VAlign_Center);

    UVerticalBox* Content = WidgetTree->ConstructWidget<UVerticalBox>(UVerticalBox::StaticClass(), TEXT("MenuContent"));
    Panel->SetContent(Content);

    UTextBlock* Eyebrow = WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), TEXT("Eyebrow"));
    Eyebrow->SetText(FText::FromString(TEXT("THE STREETS ARE YOURS")));
    Eyebrow->SetColorAndOpacity(FSlateColor(FLinearColor(1.0f, 0.39f, 0.08f, 1.0f)));
    Eyebrow->SetJustification(ETextJustify::Center);
    Content->AddChildToVerticalBox(Eyebrow);

    UTextBlock* Title = WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), TEXT("GameTitle"));
    Title->SetText(FText::FromString(TEXT("DARKLANE")));
    Title->SetColorAndOpacity(FSlateColor(FLinearColor(0.96f, 0.97f, 0.99f, 1.0f)));
    Title->SetJustification(ETextJustify::Center);
    FSlateFontInfo TitleFont = Title->GetFont();
    TitleFont.Size = 52;
    Title->SetFont(TitleFont);
    UVerticalBoxSlot* TitleSlot = Content->AddChildToVerticalBox(Title);
    TitleSlot->SetPadding(FMargin(0.0f, 8.0f, 0.0f, 4.0f));

    UTextBlock* Subtitle = WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), TEXT("Subtitle"));
    Subtitle->SetText(FText::FromString(TEXT("OWN THE STREETS.")));
    Subtitle->SetColorAndOpacity(FSlateColor(FLinearColor(0.62f, 0.66f, 0.72f, 1.0f)));
    Subtitle->SetJustification(ETextJustify::Center);
    Content->AddChildToVerticalBox(Subtitle);

    auto AddMenuButton = [this, Content](const TCHAR* Label, const FName WidgetName) -> UButton*
    {
        UButton* Button = WidgetTree->ConstructWidget<UButton>(UButton::StaticClass(), WidgetName);
        Button->SetBackgroundColor(FLinearColor(0.12f, 0.15f, 0.19f, 1.0f));

        UTextBlock* ButtonLabel = WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass());
        ButtonLabel->SetText(FText::FromString(Label));
        ButtonLabel->SetColorAndOpacity(FSlateColor(FLinearColor::White));
        ButtonLabel->SetJustification(ETextJustify::Center);
        FSlateFontInfo ButtonFont = ButtonLabel->GetFont();
        ButtonFont.Size = 18;
        ButtonLabel->SetFont(ButtonFont);
        Button->AddChild(ButtonLabel);

        USizeBox* ButtonSize = WidgetTree->ConstructWidget<USizeBox>(USizeBox::StaticClass());
        ButtonSize->SetHeightOverride(54.0f);
        ButtonSize->SetContent(Button);

        UVerticalBoxSlot* ButtonSlot = Content->AddChildToVerticalBox(ButtonSize);
        ButtonSlot->SetPadding(FMargin(0.0f, 7.0f));
        ButtonSlot->SetHorizontalAlignment(HAlign_Fill);
        return Button;
    };

    UButton* PlayButton = AddMenuButton(TEXT("PLAY"), TEXT("PlayButton"));
    PlayButton->OnClicked.AddDynamic(this, &UDLMainMenuWidget::HandlePlayPressed);

    UButton* GarageButton = AddMenuButton(TEXT("GARAGE"), TEXT("GarageButton"));
    GarageButton->OnClicked.AddDynamic(this, &UDLMainMenuWidget::HandleGaragePressed);

    UButton* WorldButton = AddMenuButton(TEXT("WORLD"), TEXT("WorldButton"));
    WorldButton->OnClicked.AddDynamic(this, &UDLMainMenuWidget::HandleWorldPressed);

    UButton* SettingsButton = AddMenuButton(TEXT("SETTINGS"), TEXT("SettingsButton"));
    SettingsButton->OnClicked.AddDynamic(this, &UDLMainMenuWidget::HandleSettingsPressed);

    StatusText = WidgetTree->ConstructWidget<UTextBlock>(UTextBlock::StaticClass(), TEXT("PrototypeStatus"));
    StatusText->SetText(FText::FromString(TEXT("LOBBY UI PROTOTYPE  |  GAMEPLAY SYSTEMS NOT CONNECTED")));
    StatusText->SetColorAndOpacity(FSlateColor(FLinearColor(0.95f, 0.42f, 0.12f, 1.0f)));
    StatusText->SetJustification(ETextJustify::Center);
    UVerticalBoxSlot* StatusSlot = Content->AddChildToVerticalBox(StatusText);
    StatusSlot->SetPadding(FMargin(0.0f, 18.0f, 0.0f, 0.0f));
}

void UDLMainMenuWidget::SetStatusMessage(const FText& Message)
{
    if (StatusText)
    {
        StatusText->SetText(Message);
    }
}

void UDLMainMenuWidget::HandlePlayPressed()
{
    SetStatusMessage(FText::FromString(TEXT("DRIVING PROTOTYPE IS NOT CONNECTED YET")));
}

void UDLMainMenuWidget::HandleGaragePressed()
{
    SetStatusMessage(FText::FromString(TEXT("GARAGE SYSTEM IS PLANNED, NOT IMPLEMENTED")));
}

void UDLMainMenuWidget::HandleWorldPressed()
{
    SetStatusMessage(FText::FromString(TEXT("OPEN WORLD IS PLANNED, NOT IMPLEMENTED")));
}

void UDLMainMenuWidget::HandleSettingsPressed()
{
    SetStatusMessage(FText::FromString(TEXT("SETTINGS SYSTEM IS PLANNED, NOT IMPLEMENTED")));
}
