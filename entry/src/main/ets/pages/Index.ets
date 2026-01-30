import { promptAction } from '@kit.ArkUI';
import { ExitViewModel } from '../viewmodel/ExitViewModel';

@Entry
@ComponentV2
struct Index {
  @Local exitVM: ExitViewModel = new ExitViewModel();

  // 系统返回操作
  // true 代表拦截返回操作，false 代表不拦截返回操作
  onBackPress(): boolean | void {
    if (!this.exitVM.isFirstExit) {
      this.exitVM.firstExit();
    } else {
      return this.exitVM.endExit();
    }
    return true;
  }

  // 组件生命周期
  aboutToDisappear(): void {
    this.exitVM.clearTimeout();
  }

  build() {
    Column() {

    }
    .width('100%')
    .height('100%')
  }
}

// @Local isShow: boolean = false;
// @Local hei: number = 0;
// Stack({ alignContent: Alignment.Top }) {
//
//   // Button()
//   //   .onClick(() => {
//   //     this.getUIContext().animateTo({
//   //       duration: 1000,
//   //       curve: Curve.Linear
//   //     }, () => {
//   //       this.isShow = !this.isShow;
//   //       if (this.isShow) {
//   //         if (this.hei < 20) {
//   //           this.hei+=1;
//   //         }
//   //       }
//   //       // this.hei = 20 ? this.hei += 1 : 0;
//   //     })
//   //   })
//   //
//   // // if (this.isShow) {
//   // Line()
//   //   .startPoint([0, 0])
//   //   .endPoint([0, this.hei])
//   //   .stroke(Color.Black)
//   // // }
//
//   Text() {
//     Span('用户首次退出')
//     Span('\n操作')
//   }
//   .fontSize(14)
//   .width(144)
//   .height(48)
//   .textAlign(TextAlign.Center)
//   .borderColor(Color.Black)
//   .borderWidth(0.7)
//   .borderRadius(24)
//
//   Line()
//     .startPoint([0, 0])
//     .endPoint([0, 30])
//     .stroke(Color.Red)
//     .padding({ left: 1 })
//     .margin({ top: 48 })
//
//   Polygon()
//     .width(10)
//     .height(5)
//     .points([[5, 5], [0, 0], [10, 0]])
//     .fill(Color.Black)
//     .margin({ top: 78 })
//
//   Text() {
//     Span('显示提示框')
//     Span('\n“再划一次退出”')
//   }
//   .fontSize(14)
//   .width(144)
//   .height(48)
//   .textAlign(TextAlign.Center)
//   .borderColor(Color.Black)
//   .borderWidth(0.7)
//   .margin({ top: 83 })
//
//   Line()
//     .startPoint([0, 0])
//     .endPoint([0, 30])
//     .stroke(Color.Black)
//     .margin({ top: 131 })
//
//
//   Polygon()
//     .width(10)
//     .height(5)
//     .points([[5, 5], [0, 0], [10, 0]])
//     .fill(Color.Black)
//     .margin({ top: 161 })
//
//
//   Text() {
//     Span('启动2S定时器')
//   }
//   .fontSize(14)
//   .width(144)
//   .height(48)
//   .textAlign(TextAlign.Center)
//   .borderColor(Color.Black)
//   .borderWidth(0.7)
//   .margin({ top: 166 })
//
//
//   Line()
//     .startPoint([0, 0])
//     .endPoint([0, 30])
//     .stroke(Color.Black)
//     .margin({ top: 214 })
//
//
//   Polygon()
//     .width(10)
//     .height(5)
//     .points([[5, 5], [0, 0], [10, 0]])
//     .fill(Color.Black)
//     .margin({ top: 244 })
//
//
//   Stack() {
//     Polygon()
//       .width(144)
//       .height(72)
//       .points([[72, 72], [0, 36], [72, 0], [144, 36]])
//       .fill(Color.White)
//       .stroke(Color.Black)
//     // .borderColor(Color.Black)
//     // .borderWidth(0.7)
//
//     Text() {
//       Span('用户是否在')
//       Span('\n2S内退出')
//     }
//     .fontSize(14)
//     .width(144)
//     .height(48)
//     .textAlign(TextAlign.Center)
//   }
//   .margin({ top: 249 })
//
//
//   Polyline()
//     .width(50)
//     .height(100)
//     .points([[50,100],[50,50],[0,50],[0,0]])
//     .fillOpacity(0)
//     .stroke(Color.Black)
//     .strokeWidth(2)
//     .margin({ top: 303 })
//
//   Polygon()
//     .width(10)
//     .height(5)
//     .points([[5, 5], [0, 0], [10, 0]])
//     .fill(Color.Black)
//     .margin({ top: 351 })
//
//   Text() {
//     Span('提示框消失')
//     Span('\n执行定时器操作')
//   }
//   .width(144)
//   .height(48)
//   .textAlign(TextAlign.Center)
//   .borderColor(Color.Black)
//   .borderWidth(0.7)
//   .margin({ top: 356 })
//
//
// }
// .width('100%')
// .height('100%')