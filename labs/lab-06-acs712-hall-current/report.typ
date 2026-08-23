#import "../../public-image.typ": public-image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "29 tháng 7 năm 2026"
#let time = "7g30"
#let practice-session = "1A"

#let ink = rgb("#000000")
#let accent = ink
#let accent-bright = ink
#let accent-wash = rgb("#f2f2f2")
#let hairline = rgb("#9a9a9a")
#let code-fill = rgb("#f7f7f7")

#set document(
  title: "Bài 6: Hiệu ứng Hall trong đo dòng điện",
  author: "Lương Hải Long, Nguyễn Trần Gia Huy",
)

#set page(
  paper: "a4",
  margin: (
    top: 1.35cm,
    bottom: 1.55cm,
    left: 1.55cm,
    right: 1.55cm,
  ),
  header: [
    #set text(size: 9.4pt, style: "italic", fill: ink)
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[#faculty]], [#align(right)[#course]],
    )
    #v(2pt)
    #line(length: 100%, stroke: 0.45pt + hairline)
  ],
  footer: context [
    #set text(size: 9.4pt, style: "italic", fill: ink)
    #line(length: 100%, stroke: 0.45pt + hairline)
    #v(2pt)
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[Chương trình Chất Lượng Cao]],
      [#align(right)[#counter(page).display()]],
    )
  ],
)

#set text(
  font: "Times New Roman",
  size: 12.15pt,
  lang: "vi",
  fill: ink,
)
#set par(justify: true, leading: 0.76em)
#set figure.caption(separator: [: ])

#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.45pt + hairline,
  zebra-fill: code-fill,
  smart-indent: true,
)

#let center-bold(body) = align(center)[
  #text(weight: "bold", size: 14pt, fill: ink)[#body]
]

#let label-cell(body) = table.cell(
  fill: accent-wash,
  align: center + horizon,
  inset: (x: 5pt, y: 7pt),
)[
  #set par(justify: false, leading: 0.7em)
  #text(weight: "bold", size: 10.8pt, fill: ink)[#body]
]

#let result-cell(body) = table.cell(
  align: left + top,
  inset: (x: 7pt, y: 7pt),
)[
  #set par(justify: true, leading: 0.76em)
  #body
]

#let section-label(body) = block(
  width: 100%,
  inset: (left: 6pt, y: 3pt),
  stroke: (left: 2.2pt + accent),
)[
  #text(weight: "bold", fill: accent)[#body]
]

#let key-result(body) = block(
  width: 100%,
  inset: (x: 7pt, y: 6pt),
  fill: accent-wash,
  stroke: 0.55pt + accent,
  radius: 1.5pt,
)[
  #set par(justify: false)
  #align(center)[#text(weight: "bold", size: 13pt)[#body]]
]

#let codebox(body) = block(width: 100%)[
  #set text(font: "Consolas", size: 6.2pt)
  #set par(leading: 0.61em)
  #body
]

#let image-note(body) = align(center)[
  #text(size: 10.2pt, style: "italic")[#body]
]

#align(center)[
  #box(width: 1.35cm, height: 3pt, fill: accent-bright)
  #v(0.12cm)
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.11cm)
  #text(
    weight: "bold",
    size: 15.6pt,
  )[BÀI 6: HIỆU ỨNG HALL TRONG ĐO DÒNG ĐIỆN]
  #v(0.07cm)
  Giảng viên phụ trách: #teacher
]

#v(0.14cm)

#align(center)[Ngày: #date #h(0.7cm) Giờ: #time]

#v(0.12cm)

#grid(
  columns: (auto, 1fr, auto, 1fr, auto, 1fr),
  column-gutter: 0.16cm,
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

#v(0.15cm)

#table(
  columns: (2.1cm, 1fr),
  stroke: 0.65pt + rgb("#5d6662"),
  align: (center, left),
  table.cell(
    colspan: 2,
    fill: accent-wash,
    inset: 5pt,
  )[#center-bold[BẢNG KẾT QUẢ]],

  label-cell([Câu hỏi chuẩn bị]),
  result-cell[
    #section-label[Phương trình đo $V_("CC")$ không phụ thuộc điện trở cầu chia]

    Gọi điện áp tại điểm giữa cầu chia là
    $ V_d = alpha V_("CC") $, với
    $ alpha = R_2 / (R_1 + R_2) $.
    Chọn $R_1, R_2$ sao cho $V_d < 1.1 " V"$ để ADC không bão hòa khi
    chuyển sang điện thế tham chiếu nội.

    #v(0.05cm)
    #grid(
      columns: (1fr, 2.5cm),
      column-gutter: 0.25cm,
      [
        Đọc cùng một $V_d$ bằng hai mức tham chiếu:
        $
           N_("CC") & = 1024 V_d / V_("CC")
                      = 1024 alpha, \
          N_("1.1") & = 1024 V_d / V_("BG")
                      = 1024 alpha V_("CC") / V_("BG"),
        $
        trong đó $V_("BG") approx 1.1 " V"$ là điện thế band-gap nội.
      ],
      [
        #align(center)[
          #image(
            "assets/cau_chia_the.jpg",
            width: 2.25cm,
            height: 3.25cm,
            fit: "contain",
          )
        ]
      ],
    )

    Chia hai phương trình làm triệt tiêu $alpha$, nên:
    $
      V_("CC")
      = V_("BG") N_("1.1") / N_("CC")
      approx 1.1 N_("1.1") / N_("CC") " V".
    $
    Vì $alpha$ bị khử, kết quả không phụ thuộc giá trị tuyệt đối của
    $R_1, R_2$. Trong phép đo chính xác, thay $1.1 " V"$ bằng
    $V_("BG,cal")$ đã hiệu chuẩn, giữ nguyên cầu chia, chờ ổn định sau khi
    đổi tham chiếu và bỏ lần đọc ADC đầu tiên.
  ],

  label-cell([Khảo sát linh kiện cảm biến dòng điện]),
  result-cell[
    #block(breakable: false)[
      #section-label[Nguyên lý, hàm truyền và điện thế cân bằng]

      Hiệu điện thế Hall trong phần tử cảm biến có dạng:
      $
        U_("Hall") = (I_c B) / (n q d),
      $
      với $I_c$ là dòng kích thích, $B$ là cảm ứng từ, $n$ là mật độ hạt
      tải, $q$ là điện tích hạt tải và $d$ là bề dày phần tử. Dòng tải
      $I_P$ tạo từ trường $B$, còn mạch ACS712 khuếch đại tín hiệu Hall
      thành hàm truyền gần tuyến tính:
      $
        V_("out") = V_q + S I_P,
        quad
        I_P = f_I(V_("out")) = (V_("out") - V_q) / S.
      $

      Với $I_P = 0 " A"$, nhóm hiệu chuẩn:
      #key-result[$ V_q = 2.4820 " V" $]
    ]

    #v(0.07cm)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 0.25cm,
      [
        #align(center)[
          #image(
            "assets/so_do_tin_hieu_acs712.jpg",
            width: 100%,
            height: 4.0cm,
            fit: "contain",
          )
        ]
        #image-note[OUT nối A0; VCC và GND dùng nguồn Arduino.]
      ],
      [
        Với $M = 1000$ mẫu:
        $
          overline(N) = 1 / M sum_(k=1)^M N_k,
          quad
          overline(V)_("out") = V_("REF") overline(N) / 1024.
        $
        Tại $V_("REF") = 4.930 " V"$:
        $
          q_V = V_("REF") / 1024
          = 4.814 " mV/LSB".
        $
        Lấy trung bình làm giảm nhiễu ngẫu nhiên trước khi xác định
        $V_q$; chương trình chỉ in điện áp, không in ADC.
      ],
    )

    #v(0.08cm)
    #text(weight: "bold")[Chương trình đo điện thế cân bằng $V_q$]
    #codebox[
      ```cpp
      // Chọn chân analog A0 để nhận điện áp OUT của ACS712.
      const uint8_t PIN_ACS712 = A0;
      // Khai báo điện áp tham chiếu ADC đã đo bằng VOM là 4,930 V.
      const float ADC_REF_V = 4.930f;
      // ADC 10 bit của Arduino Uno/Nano có 2^10 = 1024 mức lượng tử.
      const float ADC_LEVELS = 1024.0f;
      // Dùng đúng 1000 mẫu để xác định điện thế cân bằng Vq.
      const uint16_t SAMPLE_COUNT = 1000;

      // Hàm setup chỉ chạy một lần khi Arduino khởi động hoặc reset.
      void setup() {
        // Mở cổng Serial với tốc độ 115200 baud.
        Serial.begin(115200);
        // Chọn điện áp nguồn AVCC làm điện áp tham chiếu của ADC.
        analogReference(DEFAULT);
        // Cấu hình A0 là ngõ vào để đọc tín hiệu cảm biến.
        pinMode(PIN_ACS712, INPUT);
        // Chờ 500 ms để nguồn và cảm biến ổn định.
        delay(500);
      }  // Kết thúc hàm setup.

      // Hàm loop lặp liên tục quá trình đo điện thế cân bằng.
      void loop() {
        // Tạo biến 32 bit và xóa tổng ADC trước mỗi chu kỳ đo.
        uint32_t adcSum = 0;

        // Lặp từ mẫu 0 đến mẫu 999, tổng cộng đúng 1000 mẫu.
        for (uint16_t sample = 0; sample < SAMPLE_COUNT; ++sample) {
          // Đọc một mẫu ADC tại A0 rồi cộng dồn vào adcSum.
          adcSum += analogRead(PIN_ACS712);
        }  // Kết thúc vòng lặp lấy mẫu.

        // Chia tổng ADC cho 1000 để nhận giá trị ADC trung bình.
        const float adcAverage =
            (float)adcSum / SAMPLE_COUNT;
        // Đổi ADC trung bình sang Vq: Vq = Ntb x Vref / 1024.
        const float balanceVoltageV =
            adcAverage * ADC_REF_V / ADC_LEVELS;

        // In nhãn Vq; không in giá trị ADC trung bình.
        Serial.print(F(" | Vq = "));
        // In Vq với bốn chữ số sau dấu thập phân.
        Serial.print(balanceVoltageV, 4);
        // In đơn vị V và kết thúc dòng hiển thị.
        Serial.println(F(" V"));

        // Chờ 300 ms trước khi thực hiện chu kỳ đo tiếp theo.
        delay(300);
      }  // Kết thúc một chu kỳ đo Vq.
      ```
    ]

    #v(0.05cm)
    #text(weight: "bold")[Kết quả dùng để hiệu chuẩn:]
    `| Vq = 2.4820 V`
  ],

  label-cell([Đo dòng điện sử dụng cảm biến Hall]),
  result-cell[
    #section-label[Mạch tải và phương trình quy đổi]

    Mạch tải bám đúng trình tự giáo trình: nguồn DC $5 " V"$ độc lập với
    nguồn Arduino, $R_L = 68 " Ω"$ mắc nối tiếp với đường dòng điện của
    ACS712. Phần tín hiệu vẫn nối OUT $arrow.r$ A0, VCC $arrow.r$ 5V và
    GND $arrow.r$ GND của Arduino.

    #align(center)[
      #image(
        "assets/so_do_tai_68ohm.jpg",
        width: 12.8cm,
        height: 4.2cm,
        fit: "contain",
      )
    ]
    #image-note[
      Mạch tải $68 " Ω"$ dùng nguồn $5 " VDC"$ độc lập theo giáo trình.
    ]

    Với module ACS712-05B của bài thực hành:
    $
      S = 185.2 " mV/A" = 0.1852 " V/A".
    $
    Hàm đo hoàn chỉnh theo ADC trung bình là:
    $
      I_P(overline(N))
      = (V_("REF") overline(N) / 1024 - V_q) / S.
    $
    Độ phân giải dòng điện tương ứng một mức ADC:
    $
      q_I = q_V / S
      = (4.930 / 1024) / 0.1852
      = 0.0260 " A/LSB".
    $
    Vì dòng tải chỉ làm ngõ ra dịch khoảng vài mức ADC, việc xác định
    đúng $V_q$, đo đúng $V_("REF")$ và lấy trung bình nhiều mẫu có ảnh
    hưởng trực tiếp đến kết quả.

    #v(0.08cm)
    #text(weight: "bold")[Chương trình đo dòng điện]
    #codebox[
      ```cpp
      // Chọn chân analog A0 để nhận điện áp OUT của ACS712.
      const uint8_t PIN_ACS712 = A0;
      // Khai báo điện áp tham chiếu ADC đã đo bằng VOM là 4,930 V.
      const float ADC_REF_V = 4.930f;
      // ADC 10 bit của Arduino Uno/Nano có 2^10 = 1024 mức lượng tử.
      const float ADC_LEVELS = 1024.0f;
      // Khai báo điện thế cân bằng đã xác định khi Ip = 0 A.
      const float BALANCE_VOLTAGE_V = 2.482f;
      // Khai báo độ nhạy ACS712-05B: 185,2 mV/A = 0,1852 V/A.
      const float SENSITIVITY_V_PER_A = 0.1852f;
      // Dùng 5000 mẫu để ổn định kết quả Vout và Ip.
      const uint16_t SAMPLE_COUNT = 5000;

      // Hàm setup chỉ chạy một lần khi Arduino khởi động hoặc reset.
      void setup() {
        // Mở cổng Serial với tốc độ 115200 baud.
        Serial.begin(115200);
        // Chọn điện áp nguồn AVCC làm điện áp tham chiếu của ADC.
        analogReference(DEFAULT);
        // Cấu hình A0 là ngõ vào để đọc tín hiệu cảm biến.
        pinMode(PIN_ACS712, INPUT);
        // Chờ 500 ms để nguồn và cảm biến ổn định.
        delay(500);
      }  // Kết thúc hàm setup.

      // Hàm loop lặp liên tục quá trình đo dòng điện.
      void loop() {
        // Tạo biến 32 bit và xóa tổng ADC trước mỗi chu kỳ đo.
        uint32_t adcSum = 0;

        // Lặp từ mẫu 0 đến mẫu 4999, tổng cộng đúng 5000 mẫu.
        for (uint16_t sample = 0; sample < SAMPLE_COUNT; ++sample) {
          // Đọc một mẫu ADC tại A0 rồi cộng dồn vào adcSum.
          adcSum += analogRead(PIN_ACS712);
        }  // Kết thúc vòng lặp lấy mẫu.

        // Chia tổng ADC cho 5000 để nhận giá trị ADC trung bình.
        const float adcAverage =
            (float)adcSum / SAMPLE_COUNT;
        // Đổi ADC trung bình sang Vout: Vout = Ntb x Vref / 1024.
        const float outputVoltageV =
            adcAverage * ADC_REF_V / ADC_LEVELS;

        // Tính dòng điện theo giáo trình: Ip = (Vout - Vq) / S.
        const float currentA =
            (outputVoltageV - BALANCE_VOLTAGE_V) /
            SENSITIVITY_V_PER_A;

        // In nhãn Vout; không in giá trị ADC trung bình.
        Serial.print(F(" | Vout = "));
        // In Vout với bốn chữ số sau dấu thập phân.
        Serial.print(outputVoltageV, 4);
        // In đơn vị V và nhãn dòng điện Ip.
        Serial.print(F(" V | Ip = "));
        // In Ip với bốn chữ số sau dấu thập phân.
        Serial.print(currentA, 4);
        // In đơn vị A và kết thúc dòng hiển thị.
        Serial.println(F(" A"));

        // Chờ 300 ms trước khi thực hiện chu kỳ đo tiếp theo.
        delay(300);
      }  // Kết thúc một chu kỳ đo Ip.
      ```
    ]

    #v(0.06cm)
    #text(weight: "bold")[Một số dòng hiển thị đúng như ảnh thực nghiệm:]
    #codebox[
      ```text
      | Vout = 2.4951 V | Ip = 0.0706 A
      | Vout = 2.4964 V | Ip = 0.0777 A
      | Vout = 2.4971 V | Ip = 0.0817 A
      ```
    ]

    #v(0.08cm)
    #section-label[Đối chiếu lý thuyết, nguồn DC và Arduino]

    Nguồn Keithley trong ảnh đặt $U_s = 5.000 " V"$ và hiển thị
    $I_("nguồn") = 0.075 " A" = 75 " mA"$. Dòng lý thuyết qua tải
    $68 " Ω"$ là:
    $
      I_("lt") = U_s / R_L
      = 5.000 / 68
      = 0.07353 " A".
    $
    Độ dịch ngõ ra và điện áp ngõ ra dự kiến:
    $
      Delta V_("lt") & = S I_("lt")
                       = 0.1852 times 0.07353
                       = 0.01362 " V", \
        V_("out,lt") & = V_q + Delta V_("lt")
                       = 2.49562 " V".
    $
    Giá trị này phù hợp với vùng $V_("out")$ quan sát được trong ảnh.

    Từ $n = 13$ dòng Serial Monitor nhìn rõ, dùng:
    $
      overline(x) = 1 / n sum_(j=1)^n x_j,
      quad
      s_x = sqrt(1 / (n - 1) sum_(j=1)^n (x_j - overline(x))^2).
    $

    #align(center)[
      #table(
        columns: (2.5cm, 2.65cm, 3.15cm, 2.65cm),
        inset: (x: 5pt, y: 4pt),
        stroke: 0.45pt + hairline,
        align: (left, center, center, center),
        fill: (_, y) => if y == 0 { accent-wash },
        table.header(
          [#text(weight: "bold")[Đại lượng]],
          [#text(weight: "bold")[Trung bình]],
          [#text(weight: "bold")[Khoảng quan sát]],
          [#text(weight: "bold")[Độ lệch chuẩn]],
        ),
        [$V_("out")$],
        [$2.49638 " V"$],
        [$2.4951$ đến $2.4971 " V"$],
        [$0.00059 " V"$],

        [$I_P$],
        [$0.07764 " A"$],
        [$0.0706$ đến $0.0817 " A"$],
        [$0.00322 " A"$],
      )
    ]

    #block(breakable: false)[
      Sai lệch tương đối so với dòng nguồn và giá trị lý thuyết:
      $
        epsilon_("nguồn") & = abs(0.07764 - 0.075) / 0.075 times 100%
                            = 3.52%, \
           epsilon_("lt") & = abs(0.07764 - 0.07353) / 0.07353 times 100%
                            = 5.59%.
      $
    ]

    #block(breakable: false)[
      Với sai số chuẩn của các đại lượng đầu vào, độ không đảm bảo dòng
      điện có thể biểu diễn bởi:
      $
        u_c(I_P)
        = sqrt(
          (u(V_("out"))^2 + u(V_q)^2) / S^2
          + ((V_("out") - V_q) u(S) / S^2)^2
        ).
      $
    ]
    Chênh lệch vài mA là hợp lý vì $Delta V$ chỉ khoảng $13.6 " mV"$,
    tương đương gần $2.8$ mức ADC; ngoài ra còn có sai số offset $V_q$,
    độ nhạy $S$, dung sai $R_L$, điện trở dây nối, nhiễu nguồn và nhiệt
    độ. Kết quả vẫn cùng bậc và gần với số chỉ $75 " mA"$ của nguồn.

    #key-result[
      Kết quả đại diện: $V_("out") = 2.4964 " V"$,
      $I_P = 0.0777 " A" = 77.7 " mA"$.
    ]
  ],
)

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt, fill: accent)[
    MINH CHỨNG XÁC ĐỊNH ĐIỆN THẾ CÂN BẰNG
  ]
]

#v(0.12cm)

#align(center)[
  #image(
    "assets/minh_chung_can_bang_vq.jpg",
    width: 100%,
    height: 12.0cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 1: Bước đo khi $I_P = 0 " A"$, gồm ACS712, Arduino Nano, VOM,
  Serial Monitor và thẻ sinh viên của hai thành viên. Ảnh ghi lại lần
  đọc sơ bộ quanh $2.5 " V"$; sau khi đo $V_("REF") = 4.930 " V"$, nhóm
  chốt $V_q = 2.4820 " V"$ cho chương trình đo dòng điện.
]

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt, fill: accent)[
    MINH CHỨNG MẠCH TẢI VÀ NGUỒN ĐỘC LẬP
  ]
]

#v(0.12cm)

#align(center)[
  #image(
    "assets/minh_chung_do_dong.jpg",
    width: 100%,
    height: 18.0cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 2: Nguồn Keithley cấp độc lập $5.000 " V"$ cho tải $68 " Ω"$
  và hiển thị khoảng $0.075 " A"$. Màn hình máy tính cho thấy sketch cuối
  dùng $V_("REF") = 4.930 " V"$, $V_q = 2.482 " V"$,
  $S = 0.1852 " V/A"$ và lấy trung bình 5000 mẫu.
]

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 14pt, fill: accent)[
    MINH CHỨNG KẾT QUẢ TRÊN SERIAL MONITOR
  ]
]

#v(0.12cm)

#align(center)[
  #image(
    "assets/can_canh_serial_dong.jpg",
    width: 100%,
    height: 18.0cm,
    fit: "contain",
  )
]

#v(0.08cm)

#image-note[
  Hình 3: Cận cảnh mã Arduino và 13 dòng kết quả dùng để thống kê.
  $V_("out")$ nằm trong khoảng $2.4951$ đến $2.4971 " V"$;
  $I_P$ nằm trong khoảng $0.0706$ đến $0.0817 " A"$.
]
