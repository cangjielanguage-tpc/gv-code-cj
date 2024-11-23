/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package vcodelib

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Link
import std.math.abs
import std.math.MathExtension
import std.random.Random

@Component
public class VCodeComponent {
    // 验证码范围
    var allCode: String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    // 数字验证码范围
    var numberCode: String = "0123456789"
    // 验证码长度，默认值 6
    var num: Int64 = 6
    // 画布宽度，默认值 120
    var width: Int64 = 120
    // 画布高度，默认值 40
    var height: Int64 = 40
    // 画布背景色
    var bgColor: UInt32 = 0X800080
    // 画布字体颜色
    var fontColor: UInt32 = 0XFFFFFF
    // 自定义颜色 默认false
    var cuntomColor: Bool = false
    // 自定义数字验证码 默认false
    var cuntomNumber: Bool = false
    // 自定义按钮 默认false
    var customButton: Bool = false
    // 是否显示干扰点，默认 true
    var hasPoint: Bool = true
    // 是否显示干扰线，默认 true
    var hasLine: Bool = true
    // 显示指定验证码
    var curVCode: String = ""
    // 回调验证码
    @Link
    var callBackCode: String

    var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    var context: CanvasRenderingContext2D = CanvasRenderingContext2D(settings)

    func build() {
        Column(5) {
            Stack(Alignment.Center) {
                Canvas(this.context).width(120).height(40).onReady({
                    => this.draw(context)
                })
            }.onClick({
                evt => this.refreshCode()
            })
            if (customButton) {
                Button("刷新验证码").onClick {
                    evt => this.refreshCode()
                }.fontSize(16).width(130).height(45).align(Alignment.Center)
            }
        }
    }

    /**
     * 将之前在绘图上下文中的描述（路径、变形、样式）画到 canvas 中
     * @param context canvas 绘图上下文
     */
    func draw(context: CanvasRenderingContext2D) {
        context.clearRect(0, 0, this.width, this.height)
        callBackCode = this.render(context)
    }

    /**
     * 创建 canvas 绘图上下文
     * @param context canvas 绘图上下文
     */
    func render(context: CanvasRenderingContext2D) {
        context.textBaseline(TextBaseline.Bottom)
        // 随机颜色
        if (!this.cuntomColor) {
            this.bgColor = UInt32(this.randomColor(180, 240))
        }
        // 绘制矩形，并设置填充色
        context.fillStyle(this.bgColor)
        context.fillRect(0, 0, this.width, this.height)
        var vcode: String = ""
        var codeArray = this.curVCode.toRuneArray()
        if (!codeArray.isEmpty()) {
            this.num = codeArray.size
        }
        // 绘制随机生成 n 位的验证码
        for (i in 0..num) {
            var x = (this.width - 10) / this.num * i + 10
            var y = this.randomNum(this.height / 2, this.height)
            var deg = this.randomNum(-45, 45)
            var txt = this.getVCodeChar(codeArray, i).toString()
            var fontSize = this.randomNum(16, 40)
            var halfHeight = this.height / 2

            vcode += txt
            if (!cuntomColor) {
                this.fontColor = UInt32(this.randomColor(10, 100))
            }
            context.fillStyle(fontColor)
            var size = halfHeight.px
            if (fontSize < halfHeight) {
                size = fontSize.px
            }
            context.font(size: 40.px, family: "sans-serif")
            context.translate(x, y)
            context.rotate(Float64(deg) * Float64.PI / Float64(180))
            context.fillText(txt, 0, 0)
            context.rotate(Float64(-deg) * Float64.PI / Float64(180))
            context.translate(-x, -y)
        }

        // 绘制干扰线
        if (this.hasLine) {
            for (i in 0..num) {
                context.strokeStyle(UInt32(this.randomColor(90, 180)))
                context.beginPath()
                context.moveTo(this.randomNum(0, this.width), this.randomNum(0, this.height))
                context.lineTo(this.randomNum(0, this.width), this.randomNum(0, this.height))
                context.stroke()
            }
        }

        // 绘制干扰点
        if (this.hasPoint) {
            for (i in 0..num) {
                context.strokeStyle(UInt32(this.randomColor(0, 255)))
                context.beginPath()
                context.arc(Float64(this.randomNum(0, this.width)), Float64(this.randomNum(0, this.height)), Float64(1),
                    Float64(0), Float64(2) * Float64.PI)
                context.fill()
            }
        }
        return vcode
    }

    /**
     * 获取范围内的随机颜色值
     * @param {Int64} min 最小值
     * @param {Int64} max 最大值
     */
    func randomColor(min: Int64, max: Int64) {
        var r: Int64 = (abs(Random().nextInt64()) % (max - min)) + min
        var g: Int64 = (abs(Random().nextInt64()) % (max - min)) + min
        var b: Int64 = (abs(Random().nextInt64()) % (max - min)) + min
        return (r << 16) | (g << 8) | b
    }

    /**
     * 获取显示的字符
     * @param code 指定验证码
     * @param index 下标
     */
    func getVCodeChar(code: Array<Rune>, index: Int64) {
        if (!code.isEmpty()) {
            return code[index]
        }
        var allCodeArray = allCode.toRuneArray()
        if (this.cuntomNumber) {
            allCodeArray = numberCode.toRuneArray()
        }
        let indexStr: Int64 = this.randomNum(0, allCodeArray.size)
        return allCodeArray[indexStr]
    }

    /**
     * 获取范围内的随机数
     * @param {Int64} min 最小值
     * @param {Int64} max 最大值
     */
    func randomNum(min: Int64, max: Int64) {
        return (abs(Random().nextInt64()) % (max - min)) + min
    }

    /**
     * 刷新验证码
     */
    public func refreshCode() {
        return this.draw(this.context)
    }
}
