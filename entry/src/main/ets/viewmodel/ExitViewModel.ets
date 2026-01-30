import { promptAction } from "@kit.ArkUI";

@ObservedV2
export class ExitViewModel {
  // 是否为第一次退出
  @Trace isFirstExit: boolean = false;
  // 记录定时器ID，方便后续操作（销毁定时器）
  @Trace timeoutID?: number;

  // 第一次退出操作
  firstExit() {
    // 更改退出状态
    this.isFirstExit = true;
    // 清理旧的定时器（防御性编程）
    if (this.timeoutID !== undefined) {
      clearTimeout(this.timeoutID);
    }
    // 在 2S 后重置退出状态
    this.timeoutID = setTimeout(() => {
      this.isFirstExit = false;
      this.timeoutID = undefined;
    }, 2000)
    // 弹出提示框
    promptAction.openToast({ message: '再划一次退出', duration: 2000 }).catch(() => {
      // TODO: Implement error handling.
    })
  }

  // 最后一次退出操作
  endExit() {
    // 重置状态
    this.isFirstExit = false;
    // 取消定时器
    clearTimeout(this.timeoutID);
    this.timeoutID = undefined;
    // 不拦截返回操作
    return false;
  }

  // 销毁定时器
  clearTimeout() {
    // 取消定时器
    if (this.timeoutID !== undefined) {
      clearTimeout(this.timeoutID);
      this.timeoutID = undefined;
    }
  }
}