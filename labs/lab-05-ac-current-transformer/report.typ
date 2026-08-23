#import "../../public-image.typ": public-image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "15 tháng 7 2026"
#let time = "7g30"
#let practice-session = "1A"

#set document(
  title: "Bài 5: Biến dòng và đo công suất AC",
  author: "Lương Hải Long, Nguyễn Trần Gia Huy",
)
#set page(
  paper: "a4",
  margin: (top: 1.3cm, bottom: 1.55cm, left: 1.55cm, right: 1.55cm),
  header: [
    #set text(size: 9.5pt, style: "italic")
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[#faculty]], [#align(right)[#course]],
    )
  ],
  footer: context [
    #set text(size: 9.5pt, style: "italic")
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[Chương trình Chất Lượng Cao]],
      [#align(right)[#counter(page).display()]],
    )
  ],
)
#set text(font: "Times New Roman", size: 12.45pt, lang: "vi")
#set par(justify: true, leading: 0.78em)
#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.4pt + luma(175),
  zebra-fill: luma(250),
  smart-indent: true,
)

#let center-bold(body) = align(center)[#text(weight: "bold", size: 14pt)[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.72em)
  #align(center + horizon)[#text(weight: "bold", size: 10.8pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.78em)
  #body
]
#let key-result(body) = block(
  width: 100%,
  inset: (x: 2pt, y: 3pt),
)[
  #set par(justify: false)
  #align(center)[#text(size: 13.6pt, weight: "bold")[#body]]
]
#let codebox(body) = block(width: 100%)[
  #set text(font: "Consolas", size: 6.35pt)
  #set par(leading: 0.62em)
  #body
]
#let image-note(body) = align(center)[
  #text(size: 10.3pt, style: "italic")[#body]
]

#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.14cm)
  #text(
    weight: "bold",
    size: 16pt,
  )[BÀI 5: BIẾN DÒNG VÀ ĐO CÔNG SUẤT AC]
  #v(0.08cm)
  Giảng viên phụ trách: #teacher
]

#v(0.16cm)

#align(center)[Ngày: #date #h(0.7cm) Giờ: #time]

#v(0.12cm)

#grid(
  columns: (auto, 1fr, auto, 1fr, auto, 1fr),
  column-gutter: 0.15cm,
  [#text(weight: "bold")[Lớp:]],
  [#class-name],
  [#text(weight: "bold")[Ca:]],
  [#practice-session],
  [#text(weight: "bold")[Nhóm:]],
  [#group-no],
)

#v(0.12cm)

#grid(
  columns: (1.9cm, 1fr),
  row-gutter: 0.06cm,
  [#text(weight: "bold")[Thành viên:]],
  [- #text(weight: "bold")[Lương Hải Long] - MSSV: 22207056],

  [], [- #text(weight: "bold")[Nguyễn Trần Gia Huy] - MSSV: 24207118],
)

#v(0.14cm)

#table(
  columns: (2.0cm, 1fr),
  stroke: 0.7pt,
  inset: (x: 6pt, y: 6pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 5pt)[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Khảo sát hoạt động của biến dòng]],
  [#result-cell[
    Biến dòng trong bài thực hành có định mức $5 " A" / 5 " mA"$. Dây cấp tải đi xuyên lõi tạo cuộn sơ cấp nên $n_1 = 1$; cuộn thứ cấp có tỉ số vòng dây tương đương $n_2 = 1000$. Điện trở gánh $R_L$ trong giáo trình, ký hiệu $R_b$ trong phần tính toán, có giá trị $R_L = R_b = 1 " kΩ"$.

    #v(0.06cm)
    #text(weight: "bold")[Quan hệ dòng điện của biến dòng]
    $
      i_1 / i_2 = n_2 / n_1 = K_I,
      quad K_I = 1000,
      quad i_2 = i_1 / K_I,
      quad i_1 = K_I i_2.
    $
    Khi chọn điện trở gánh theo điện áp thứ cấp mong muốn $E_o$:
    $
      R_b = (E_o / i_1) dot (n_2 / n_1).
    $
    Vì điện áp trên điện trở gánh là $v_b(t) = i_2(t)R_b$:
    $
      i_("2,RMS") = V_("b,RMS") / R_b,
      quad i_("1,RMS") = K_I V_("b,RMS") / R_b.
    $

    #text(weight: "bold")[Các đại lượng đo bằng máy đo sóng]
    Đo trực tiếp dạng sóng hai đầu $R_b$, tần số $f$, biên độ đỉnh-đỉnh $V_("pp")$ và $V_("b,RMS")$. Với sóng sin không méo:
    $
      V_("pp") = V_("max") - V_("min"),
      quad V_("b,RMS") = V_("pp") / (2 sqrt(2)).
    $
    Công suất biểu kiến của tải AC và công suất tác dụng là:
    $
      S_("load") = U_("load,RMS") i_("1,RMS"),
      quad P_("load") = U_("load,RMS") i_("1,RMS") cos phi.
    $
    Công thức $V_("b,RMS") = V_("pp") / (2 sqrt(2))$ chỉ dùng cho sóng sin không méo. Với tải LED, cần lấy RMS trực tiếp vì dạng sóng có thể chứa các xung chuyển mạch.

    #v(0.06cm)
    #text(weight: "bold")[Số liệu đo trên máy đo sóng (Hình 1).] \
    Kênh CH2 hiển thị trực tiếp $f_("CH2") = 1.563 " kHz"$, $V_("pp") = 512.0 " mV"$ và $V_("b,RMS") = 57.23 " mV"$. Màn hình cũng báo amplitude $12.00 " mV"$; do tín hiệu gồm các xung nhọn, giá trị RMS đo trực tiếp được chọn để quy đổi dòng điện thay vì suy ra từ $V_("pp")$.
    $
      i_("2,RMS") = (57.23 times 10^(-3)) / 1000 = 57.23 " μA",
      quad i_("1,RMS") = 1000 i_("2,RMS") = 57.23 " mA".
    $
    Nếu điện áp hiệu dụng tại tải là $U_("load,RMS") = 220 " V"$, công suất biểu kiến tương ứng là:
    $
      S_("load") = 220 times 0.05723 = 12.59 " VA".
    $
    Dòng xung có tần số hiển thị $1.563 " kHz"$ không được đồng nhất với tần số lưới. Nhãn $15 " W"$ trên bóng LED là công suất danh định; chưa thể suy ra $P_("load")$ hoặc $cos phi$ nếu không đo đồng thời điện áp và công suất tác dụng.
  ]],

  [#label-cell[Thiết bị đo dòng điện AC]],
  [#result-cell[
    #text(weight: "bold")[Phương trình quy đổi ADC, dòng điện, RMS và tần số]
    Arduino đọc vi sai giữa A0 và A1. Với mẫu thứ $k$:
    $
      x_k = "ADC"_("A0",k) - "ADC"_("A1",k),
      quad v_("b",k) = (V_("REF") / 1024) x_k,
      quad i_("1",k) = (K_I / R_b) v_("b",k).
    $
    Vì $K_I = 1000$ và $R_b = 1000 " Ω"$, hàm quy đổi trong chương trình là
    $ i_1(v_b) = (K_I / R_b)v_b = v_b " A" $
    khi $v_b$ được tính bằng V. Với $V_("REF") = 4.9 " V"$, độ phân giải lý tưởng là:
    $
      q_V = V_("REF") / 1024 = 4.785 " mV/LSB",
      quad q_("I1") = (K_I / R_b)q_V = 4.785 " mA/LSB".
    $
    Trên $N$ mẫu liên tiếp, giá trị hiệu dụng được xác định bởi:
    $
      V_("b,RMS") = sqrt((1 / N) sum_(k=1)^N v_("b",k)^2),
      quad i_("1,RMS") = sqrt((1 / N) sum_(k=1)^N i_("1",k)^2).
    $
    Nếu phát hiện $M$ lần qua 0 theo chiều âm sang dương tại các thời điểm $t_1, t_2, ..., t_M$ thì:
    $
      f = (M - 1) / (t_M - t_1),
      quad S_("load") = U_("load,RMS") i_("1,RMS").
    $
    Với dạng xung trên tải LED, báo cáo dùng $V_("b,RMS")$ đo trực tiếp trên máy đo sóng để tính RMS; không dùng công thức sóng sin từ $V_("pp")$.

    #v(0.08cm)
    #text(weight: "bold")[Mã nạp để vẽ điện áp thứ cấp (khớp Hình 2)]
    Mã giữ nguyên biến, hằng số, phép tính và lệnh xuất Serial Plotter như ảnh minh chứng; chỉ đổi chú thích sang tiếng Việt.
    #codebox[
      ```cpp
      #define VREF 4.9 // Điện áp tham chiếu đã dùng khi quy đổi ADC sang V.

      const int analogInPin0 = A0; // Chân đọc một đầu của điện trở gánh.
      const int analogInPin1 = A1; // Chân đọc đầu còn lại của điện trở gánh.

      void setup() {
        Serial.begin(115200); // Mở Serial Plotter ở đúng tốc độ 115200 baud.
        analogReference(DEFAULT); // Dùng điện áp nguồn làm tham chiếu ADC.
      }

      void loop() {
        int Xn = analogRead(analogInPin0) - analogRead(analogInPin1); // Lấy ADC vi sai A0-A1.
        float vol = VREF * (Xn / 1024.0); // Đổi ADC vi sai thành điện áp trên RL, đơn vị V.
        float mvol = vol * 1000; // Đổi điện áp từ V sang mV.
        Serial.println(mvol, 3); // Xuất điện áp thứ cấp để Serial Plotter vẽ.
      }
      ```
    ]

    #v(0.06cm)
    #text(weight: "bold")[Mã đã hiệu chỉnh để vẽ dòng sơ cấp (khớp Hình 3)]
    Phần hiệu chỉnh giữ đúng chuỗi xử lý của giáo trình: đọc vi sai $arrow.r$ điện áp trên $R_L$ $arrow.r$ dòng thứ cấp $arrow.r$ dòng sơ cấp.
    #codebox[
      ```cpp
      #define VREF 4.9 // Điện áp tham chiếu đã dùng khi quy đổi ADC sang V.
      #define RL 1000.0 // Điện trở gánh RL = 1 kOhm.
      #define CT_RATIO 1000.0 // Tỉ số biến dòng 5 A / 5 mA.

      const int analogInPin0 = A0; // Chân đọc một đầu của điện trở gánh.
      const int analogInPin1 = A1; // Chân đọc đầu còn lại của điện trở gánh.

      void setup() {
        Serial.begin(115200); // Mở Serial Plotter ở đúng tốc độ 115200 baud.
        analogReference(DEFAULT); // Dùng điện áp nguồn làm tham chiếu ADC.
      }

      void loop() {
        int Xn = analogRead(analogInPin0) - analogRead(analogInPin1); // Lấy ADC vi sai A0-A1.
        float vol = VREF * (Xn / 1024.0); // Đổi ADC vi sai thành điện áp trên RL, đơn vị V.
        float i2 = vol / RL; // Tính dòng thứ cấp i2 theo định luật Ohm.
        float i1 = i2 * CT_RATIO; // Quy đổi i2 về dòng sơ cấp i1, đơn vị A.
        Serial.println(i1, 3); // Xuất dòng sơ cấp để Serial Plotter vẽ.
      }
      ```
    ]

    #v(0.08cm)
    #key-result[Hình 2 biểu diễn $v_b(t)$ theo mV; Hình 3 biểu diễn $i_1(t)$ theo A. Máy đo sóng chốt $f$, $V_("pp")$ và $V_("b,RMS")$; từ đó tính $i_("1,RMS")$ và $S_("load")$ theo các phương trình ở trên.]
  ]],
)

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt)[Minh chứng thực nghiệm bằng máy đo sóng]
]

#v(0.12cm)

#align(center)[
  #image(
    "../HinhTuan5/z8044200770562_1f5d79709e26c6a962ad5d1e13f08d8e.jpg",
    width: 100%,
    height: 18.2cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 1: Đo trực tiếp tại Tektronix TBS 1000C, CH2: $f = 1.563 " kHz"$, $V_("pp") = 512.0 " mV"$, $V_("RMS") = 57.23 " mV"$. Ảnh thể hiện cả mạch, bóng LED 15 W và thẻ sinh viên hai thành viên.
]

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt)[Minh chứng quy đổi điện áp thứ cấp]
]

#v(0.12cm)

#align(center)[
  #image(
    "../HinhTuan5/z8044200762720_396e4c5ad9216446a64781881032800f.jpg",
    width: 100%,
    height: 18.2cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 2: Arduino Nano đọc vi sai A0-A1, dùng $V_("REF") = 4.9 " V"$ và xuất $v_b$ theo mV lên Serial Plotter tại 115200 baud. Mạch biến dòng, tải LED và hai thành viên được chụp cùng lúc.
]

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt)[Minh chứng quy đổi dòng sơ cấp]
]

#v(0.12cm)

#align(center)[
  #image(
    "../HinhTuan5/z8044200745165_d00c7d5a5e60f7fd8759e53dacf965c2.jpg",
    width: 100%,
    height: 18.2cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 3: Mã đặt $K_I = 1000$, quy đổi $i_2 = v_b / R_b$ và $i_1 = K_I i_2$; Serial Plotter biểu diễn dòng sơ cấp. Ảnh cho thấy Arduino Nano đã nạp chương trình thành công.
]
