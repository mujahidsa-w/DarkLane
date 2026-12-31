#pragma once

#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "DLMainMenuWidget.generated.h"

class UTextBlock;

UCLASS()
class DARKLANE_API UDLMainMenuWidget : public UUserWidget
{
    GENERATED_BODY()

protected:
    virtual void NativeOnInitialized() override;

private:
    UPROPERTY()
    TObjectPtr<UTextBlock> StatusText;

    UFUNCTION()
    void HandlePlayPressed();

    UFUNCTION()
    void HandleGaragePressed();

    UFUNCTION()
    void HandleWorldPressed();

    UFUNCTION()
    void HandleSettingsPressed();

    void SetStatusMessage(const FText& Message);
};
