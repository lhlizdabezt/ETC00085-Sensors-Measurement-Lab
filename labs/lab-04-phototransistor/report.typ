#import "../../public-image.typ": public-image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "24 tháng 6 2026"
#let time = "7g30"
#let practice-session = "1A"

#set document(
  title: "Bài 4: Đo đại lượng quang - Transistor quang",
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
#set text(font: "Times New Roman", size: 12.6pt, lang: "vi")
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
#let image-note(body) = align(center)[
  #text(size: 10.3pt, style: "italic")[#body]
]
#let codebox(body) = block(width: 100%)[
  #set text(font: "Consolas", size: 7.0pt)
  #body
]
#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.14cm)
  #text(weight: "bold", size: 16pt)[BÀI 4: CẢM BIẾN ÁNH SÁNG - TRANSISTOR QUANG]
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
  columns: (2.05cm, 1fr),
  stroke: 0.7pt,
  inset: (x: 6pt, y: 6pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 5pt)[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Khảo sát transistor quang]],
  [#result-cell[
    Thiết bị gồm Arduino Nano, cảm biến quang TEPT5700, một điện trở tải $R_L=10 " kΩ"$, hai dây nối đực-đực và VOM. TEPT5700 được mắc theo kiểu cực góp chung: collector nối 5 V; emitter nối A0 và một đầu $R_L$; đầu còn lại của $R_L$ nối GND.

    Điện áp đo trên điện trở tải là $V_("RL")=0.960 " V"$. Điện áp giữa collector và emitter:
    $
      V_("CE")=V_("CC")-V_("RL")
      =5.000 " V"-0.960 " V"
      =4.040 " V".
    $

    Dòng điện cực E đi qua điện trở tải:
    $
      I_E=V_("RL")/R_L
      =(0.960 " V")/(10000 " Ω")
      =0.000096 " A"
      =96 " µA".
    $

    Từ phương trình đặc tuyến $I_E("µA")=0.75E_v("lx")$:
    $
      E_v=(96 " µA")/(0.75 " µA/lx")=128 " lx".
    $

    #align(center)[#text(
      weight: "bold",
    )[Kết quả khảo sát: $V_("RL")=0.960 " V"$, $I_E=96 " µA"$, $E_v=128 " lx"$.]]

    #v(0.10cm)
    #align(center)[
      #image(
        "assets/minh_chung_mach_0960.jpg",
        width: 100%,
        height: 11.7cm,
        fit: "contain",
      )
    ]
    #image-note[Hình 1: Ảnh cận mạch có board, transistor quang, điện trở tải 10 kΩ, hai que VOM chạm vào mạch và thẻ sinh viên; VOM hiển thị 0,960 V.]
  ]],

  [#label-cell[Thiết bị đo cường độ ánh sáng]],
  [#result-cell[
    #text(weight: "bold")[Phương trình độ rọi theo dòng điện cực E]

    Từ đặc tuyến TEPT5700 trong tài liệu thực hành, chọn hai điểm:
    $
      A(E_1,I_1)=(10 " lx",7.5 " µA"),
      quad B(E_2,I_2)=(1000 " lx",750 " µA").
    $

    Đặt $I_E=a E_v^b$. Số mũ $b$ và hệ số $a$ được tính như sau:
    $
      b=(log(I_2/I_1))/(log(E_2/E_1))
      =(log(750/7.5))/(log(1000/10))=1,
    $
    $
      a=I_1/E_1^b=(7.5 " µA")/(10 " lx")=0.75 " µA/lx".
    $

    Suy ra:
    $
      I_E("µA")=0.75 E_v("lx"),
      quad E_v("lx")=I_E("µA")/0.75.
    $

    Kiểm tra đơn vị:
    $
      I_E("µA")=V_("RL")/R_L times 10^6,
    $
    $
      [E_v]="µA"/("µA/lx")="lx".
    $

    Với $R_L=10000 " Ω"$, công thức có thể viết trực tiếp theo điện áp:
    $
      I_E("µA")=100V_("RL"),
      quad E_v("lx")=133.33V_("RL").
    $

    #text(weight: "bold")[Mã nguồn Arduino]

    #codebox[
      ```cpp
      const int sensorPin = A0; // Chọn A0 để đọc điện áp trên điện trở tải.
      const float VREF = 5.0; // Điện áp tham chiếu ADC là 5,0 V.
      const float RLOAD = 10000.0; // Điện trở tải có giá trị 10 kΩ.
      const float CURRENT_PER_LUX = 0.75; // Hệ số 0,75 µA/lx từ đặc tuyến.
      const int SAMPLE_COUNT = 100; // Lấy trung bình 100 mẫu ADC.

      void setup() { // Hàm setup chạy một lần khi Arduino khởi động.
        Serial.begin(9600); // Mở Serial Monitor ở tốc độ 9600 baud.
        analogReference(DEFAULT); // Dùng điện áp nguồn làm tham chiếu ADC.
      } // Kết thúc hàm setup.

      void loop() { // Hàm loop thực hiện phép đo liên tục.
        long adcSum = 0; // Xóa tổng ADC trước mỗi đợt lấy mẫu.

        for (int i = 0; i < SAMPLE_COUNT; i++) { // Lặp 100 lần.
          adcSum += analogRead(sensorPin); // Đọc ADC tại A0 và cộng vào tổng.
          delay(2); // Chờ 2 ms giữa hai mẫu.
        } // Kết thúc vòng lặp lấy mẫu.

        // Tính giá trị ADC trung bình, giữ lại phần thập phân.
        float adcValue = adcSum / (float)SAMPLE_COUNT;

        // Đổi giá trị ADC trung bình thành điện áp V_RL.
        float voltage = adcValue * VREF / 1023.0;

        // Tính dòng điện cực E theo µA từ I = V/R.
        float currentMicroA = voltage / RLOAD * 1000000.0;

        // Tính độ rọi theo phương trình E_v = I_E/0,75.
        float illuminanceLux = currentMicroA / CURRENT_PER_LUX;

        Serial.print("V = "); // In nhãn điện áp.
        Serial.print(voltage, 3); // In điện áp với ba số thập phân.
        Serial.print(" V\tI = "); // In đơn vị V và nhãn dòng điện.
        Serial.print(currentMicroA, 2); // In dòng điện theo µA.
        Serial.print(" uA\tE = "); // In đơn vị uA và nhãn độ rọi.
        Serial.print(illuminanceLux, 2); // In độ rọi theo lux.
        Serial.println(" lux"); // In đơn vị lux rồi xuống dòng.

        delay(500); // Chờ 0,5 giây trước lần đo tiếp theo.
      } // Kết thúc hàm loop.
      ```
    ]

    #v(0.10cm)
    #align(center)[
      #image(
        "assets/minh_chung_vom_code_1170.jpg",
        width: 100%,
        height: 13.8cm,
        fit: "contain",
      )
    ]
    #image-note[Hình 2: Ảnh có chương trình, Serial Monitor, board Arduino, mạch TEPT5700, VOM 1,170 V, hai que đo và thẻ sinh viên.]

    Với $V_("RL")=1.170 " V"$:
    $
      I_E=1.170/10000 times 10^6=117 " µA",
      quad E_v=117/0.75=156 " lx".
    $

    #align(center)[#text(
      weight: "bold",
    )[Kết quả thiết bị đo: $V=1.170 " V"$, $I=117 " µA"$, $E=156 " lx"$.]]

    Hai lần chụp cho kết quả 128 lx và 156 lx. Mức chênh lệch xuất hiện khi góc chiếu sáng, vị trí cảm biến và bóng che của tay thay đổi. Giá trị lux là kết quả ước lượng theo đặc tuyến điển hình của TEPT5700.

  ]],
)
