import MessageBox from "sap/m/MessageBox";
import BusyIndicator from "sap/m/BusyIndicator";

/**
 * Handles a process that requires user confirmation via MessageBox.
 * Displays a confirmation dialog, executes the provided async operation only if confirmed,
 * and shows success/error feedback accordingly.
 *
 * @param options Configuration object
 * @param options.confirmMessage The question/message shown in the confirmation dialog
 * @param options.confirmTitle Optional title for the confirmation dialog (default: "Confirm")
 * @param options.process The asynchronous operation to execute after confirmation
 * @param options.successMessage Optional success message (default: "Operation completed successfully")
 * @param options.errorMessagePrefix Optional prefix for error messages (default: "Operation failed")
 * @param options.showBusyIndicator Whether to show a BusyIndicator during the process (default: true)
 * @param options.onSuccess Optional callback after successful completion
 * @param options.onError Optional callback after error (receives the error object)
 * @param options.onFinally Optional callback executed in both success and error cases
 */
export async function handleProcessWithConfirm(options: {
  confirmMessage: string;
  confirmTitle?: string;
  process: () => Promise<void>;
  successMessage?: string;
  errorMessagePrefix?: string;
  showBusyIndicator?: boolean;
  onSuccess?: () => void;
  onError?: (error: unknown) => void;
  onFinally?: () => void;
}): Promise<void> {
  const {
    confirmMessage,
    confirmTitle = "Confirm",
    process,
    successMessage = "Operation completed successfully",
    errorMessagePrefix = "Operation failed",
    showBusyIndicator = true,
    onSuccess,
    onError,
    onFinally,
  } = options;

  return new Promise<void>((resolve, reject) => {
    MessageBox.confirm(confirmMessage, {
      title: confirmTitle,
      actions: [MessageBox.Action.OK, MessageBox.Action.CANCEL],
      emphasizedAction: MessageBox.Action.OK,
      onClose: (action: string | null) => {
        if (action !== MessageBox.Action.OK) {
          onFinally?.();
          resolve();
          return;
        }

        let busyIndicator: BusyIndicator | undefined;

        try {
          if (showBusyIndicator) {
            busyIndicator = new BusyIndicator({
              text: "Processing...",
            });
            busyIndicator.setBusy(true);
          }

          process()
            .then(() => {
              MessageBox.success(successMessage, {
                title: "Success",
                onClose: () => {
                  onSuccess?.();
                  onFinally?.();
                  resolve();
                },
              });
            })
            .catch((error) => {
              const errorMsg =
                error instanceof Error ? error.message : String(error);
              MessageBox.error(`${errorMessagePrefix}: ${errorMsg}`, {
                title: "Error",
                onClose: () => {
                  onError?.(error);
                  onFinally?.();
                  reject(error);
                },
              });
            })
            .finally(() => {
              busyIndicator?.setBusy(false);
            });
        } catch (error) {
          busyIndicator?.setBusy(false);
          reject(error);
        }
      },
    });
  });
}
