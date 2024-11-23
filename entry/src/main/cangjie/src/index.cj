/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import vcodelib.*

@Entry
@Component
class EntryView {
    @State
    var callBackCode: String = ""

    func build() {
        Column(5) {
            Text("无干扰线、无干扰点").fontSize(16)
            VCodeComponent(hasPoint: false, hasLine: false, callBackCode: "")

            Text("有干扰线、无干扰点").fontSize(16)
            VCodeComponent(hasPoint: false, callBackCode: "")

            Text("有干扰线、有干扰点").fontSize(16)
            VCodeComponent(callBackCode: "")

            Text("回调当前验证码值 ${callBackCode}").fontSize(16)
            VCodeComponent(callBackCode: callBackCode)

            Text("外部主动刷新验证码").fontSize(16)
            VCodeComponent(callBackCode: "", customButton: true)

            Text("自定义紫色背景、白色字体").fontSize(16)
            VCodeComponent(callBackCode: "", cuntomColor: true, bgColor: 0X800080, fontColor: 0XFFFFFF)

            Text("纯数字验证码").fontSize(16)
            VCodeComponent(callBackCode: "", cuntomNumber: true)

            Text("显示指定验证码dpY7U9").fontSize(16)
            VCodeComponent(callBackCode: "", curVCode: "dpY7U9")
        }.alignItems(HorizontalAlign.Center).width(100.percent).height(100.percent)
    }
}
