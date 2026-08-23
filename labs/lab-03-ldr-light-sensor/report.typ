#import "../../public-image.typ": public-image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "17 tháng 6 2026"
#let time = "7g30"
#let practice-session = "1A"

#let vcc = "5.0"
#let r1 = "10000"
#let ra = "18000"
#let ea = "10"
#let gamma-val = "0.9"
#let v-dark = "1.588"
#let r-dark = "4654.2"
#let eb-dark = "44.95"
#let v-light = "1.189"
#let r-light = "3119.9"
#let eb-light = "70.10"

#set document(
  title: "Bài 3: Đo đại lượng quang - Quang trở",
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
#set text(font: "Times New Roman", size: 12.8pt, lang: "vi")
#set par(justify: true, leading: 0.8em)
#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.45pt + luma(170),
  zebra-fill: luma(250),
  smart-indent: true,
)

#let center-bold(body) = align(center)[#text(weight: "bold", size: 14pt)[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.72em)
  #align(center + horizon)[#text(weight: "bold", size: 12pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.8em)
  #body
]
#let key-result(body) = block(
  width: 100%,
  inset: (x: 2pt, y: 3pt),
)[
  #set par(justify: false)
  #text(size: 14.5pt, weight: "bold")[#body]
]
#let codebox(body) = block(width: 100%)[#set text(
    font: "Consolas",
    size: 7.0pt,
  ); #body]
#let image-note(body) = align(center)[
  #text(size: 10.5pt, style: "italic")[#body]
]

#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.14cm)
  #text(weight: "bold", size: 16pt)[BÀI 3: CẢM BIẾN ÁNH SÁNG - QUANG TRỞ]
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
  columns: (1.55cm, 1fr),
  stroke: 0.7pt,
  inset: (x: 6pt, y: 6pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 5pt)[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Câu hỏi chuẩn bị]],
  [#result-cell[
    #text(
      weight: "bold",
    )[So sánh hoạt động, ưu nhược điểm của quang trở với diode thu quang:] \
    Quang trở là linh kiện có điện trở thay đổi theo ánh sáng. Khi được chiếu sáng, điện trở của quang trở giảm; khi bị che tối, điện trở tăng. Mạch đo đơn giản vì chỉ cần tạo cầu chia áp rồi đưa điện áp ngõ ra vào ADC của Arduino. Nhược điểm là đáp ứng không tuyến tính với quang thông, thời gian đáp ứng tương đối cao, băng thông giới hạn và đặc tính không ổn định.

    Diode thu quang tạo dòng điện khi vùng tiếp giáp PN nhận ánh sáng. Diode thu quang có tốc độ đáp ứng nhanh hơn và phù hợp đo tín hiệu biến thiên nhanh, nhưng dòng ra nhỏ nên thường cần mạch khuếch đại hoặc mạch chuyển dòng sang áp.
  ]],

  [#label-cell[Khảo sát quang trở]],
  [#result-cell[
    Mạch đo dùng $R_1 = #r1 " Ω"$, nguồn $V_("CC") = #vcc " V"$ từ Arduino Nano. Quang trở là $R_2$ trong cầu chia áp và điện áp đo được là $V_("out")$ rơi trên quang trở:
    $ V_("out") = V_("CC") dot R_("LDR") / (R_1 + R_("LDR")) $
    Suy ra:
    $ R_("LDR") = R_1 dot V_("out") / (V_("CC") - V_("out")) $

    #v(0.08cm)
    Đặc tuyến quang trở theo tài liệu:
    $ gamma = log(R_A / R_B) / log(E_B / E_A) $
    Suy ra công thức tính độ rọi tại điểm B:
    $ E_B = E_A dot (R_A / R_B)^(1 / gamma) $
    với $R_A = 18 " kΩ" = #ra " Ω"$, $E_A = #ea " lx"$ và hệ số γ = #gamma-val.

    #v(0.10cm)
    #text(weight: "bold")[Trường hợp che quang trở / không có ánh sáng:] \
    Điện thế thực tế rơi trên quang trở:
    #key-result[$ V_("out,dark") = #v-dark " V" $]
    $ R_("dark") = #r1 dot #v-dark / (#vcc - #v-dark) = #r-dark " Ω" $
    $ E_("dark") = #ea dot (#ra / #r-dark)^(1 / #gamma-val) = #eb-dark " lx" $

    #v(0.10cm)
    #text(weight: "bold")[Trường hợp không che quang trở / có ánh sáng:] \
    Điện thế thực tế rơi trên quang trở:
    #key-result[$ V_("out,light") = #v-light " V" $]
    $ R_("light") = #r1 dot #v-light / (#vcc - #v-light) = #r-light " Ω" $
    $
      E_("light") = #ea dot (#ra / #r-light)^(1 / #gamma-val) = #eb-light " lx"
    $

    #v(0.10cm)
    Khi có ánh sáng, điện áp trên quang trở giảm từ $#v-dark " V"$ xuống $#v-light " V"$, điện trở quang trở cũng giảm từ $#r-dark " Ω"$ xuống $#r-light " Ω"$. Kết quả này đúng với đặc tính của quang trở: ánh sáng tăng thì điện trở giảm.
  ]],

  [#label-cell[Minh chứng đo khi che]],
  [#result-cell[
    #align(center)[
      #image(
        "assets/vom_dark_1588.jpg",
        width: 100%,
        height: 8.1cm,
        fit: "contain",
      )
    ]
    #image-note[Hình 1: Che quang trở bằng nắp, đo trực tiếp trên linh kiện; VOM hiển thị 1.588 V, có board mạch và thẻ sinh viên.]
  ]],

  [#label-cell[Minh chứng đo khi sáng]],
  [#result-cell[
    #align(center)[
      #image(
        "assets/vom_light_1189.jpg",
        width: 100%,
        height: 8.1cm,
        fit: "contain",
      )
    ]
    #image-note[Hình 2: Quang trở tiếp xúc ánh sáng, que đo chạm trực tiếp trên linh kiện; VOM hiển thị 1.189 V.]
  ]],

  [#label-cell[Minh chứng bổ sung]],
  [#result-cell[
    #align(center)[
      #image(
        "assets/vom_0478_rotated.jpg",
        width: 100%,
        height: 8.1cm,
        fit: "contain",
      )
    ]
    #image-note[Hình 3: Minh chứng bổ sung cách đặt que đo trực tiếp trên hai chân quang trở; VOM hiển thị 0.478 V trong một lần đo khác.]
  ]],

  [#label-cell[Thiết bị đo cường độ sáng]],
  [#result-cell[
    #text(
      weight: "bold",
    )[Mã nguồn chương trình đo cường độ ánh sáng dựa trên quang trở:] \
    #codebox[
      ```cpp
      const int PIN_LDR = A0;        // Chân A0 nhận điện áp Vout từ quang trở.

      const float VCC = 5.0;         // Nguồn 5 V lấy từ Arduino Nano.

      const float R1 = 10000.0;      // Điện trở cố định R1 = 10 kOhm.

      const float RA = 18000.0;      // RA = 18 kOhm theo thông số tài liệu.

      const float EA = 10.0;         // EA = 10 lux theo thông số tài liệu.

      const float GAMMA = 0.9;       // Hệ số gamma của quang trở.

      void setup() {                 // Hàm setup chạy một lần khi cấp nguồn.
        Serial.begin(9600);          // Mở Serial Monitor ở tốc độ 9600 baud.
      }

      void loop() {                  // Hàm loop lặp liên tục trong lúc đo.
        int adc = analogRead(PIN_LDR); // Đọc ADC 10 bit từ A0, giá trị 0-1023.

        float vout = adc * VCC / 1023.0; // Đổi ADC sang điện áp Vout.

        float rLdr = R1 * vout / (VCC - vout); // Tính điện trở quang trở.

        float EB = EA * pow(RA / rLdr, 1.0 / GAMMA); // Tính độ rọi EB.

        Serial.print("ADC = ");      // In nhãn giá trị ADC.
        Serial.print(adc);           // In giá trị ADC đo được.

        Serial.print(" | Vout = ");  // In nhãn điện áp Vout.
        Serial.print(vout, 3);       // In Vout với 3 chữ số thập phân.
        Serial.print(" V");          // In đơn vị volt.

        Serial.print(" | R_LDR = "); // In nhãn điện trở quang trở.
        Serial.print(rLdr, 1);       // In R_LDR với 1 chữ số thập phân.
        Serial.print(" ohm");        // In đơn vị ohm.

        Serial.print(" | EB = ");    // In nhãn cường độ sáng EB.
        Serial.print(EB, 2);         // In EB với 2 chữ số thập phân.
        Serial.println(" lux");      // In đơn vị lux và xuống dòng.

        delay(500);                  // Chờ 0,5 giây trước lần đo tiếp theo.
      }
      ```
    ]

    #v(0.10cm)
    #text(weight: "bold")[Kết quả in ra Serial Monitor khi có ánh sáng:] \
    Serial Monitor dao động quanh $V_("out") approx 1.23 " V"$, $R_("LDR") approx 3.27 " kΩ"$ và $E_B approx 66.6 " lx"$. Giá trị điện áp này gần với số đo VOM $1.189 " V"$; sai khác nhỏ do tay che sáng, vị trí que đo và cường độ sáng môi trường thay đổi trong lúc chụp.
  ]],
)

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt)[Minh chứng Arduino IDE khi có ánh sáng]
]

#v(0.12cm)

#align(center)[
  #image(
    "assets/serial_light.jpg",
    width: 100%,
    height: 18cm,
    fit: "contain",
  )
]

#v(0.08cm)

#align(center)[
  #text(size: 10.5pt, style: "italic")[
    Hình 4: Ảnh nguyên bản Arduino IDE, có mã nguồn, Serial Monitor, board mạch và thẻ sinh viên của nhóm.
  ]
]
