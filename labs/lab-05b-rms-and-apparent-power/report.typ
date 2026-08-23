#import "../../public-image.typ": public-image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "22 tháng 7 2026"
#let time = "7g30"
#let practice-session = "1A"

#set document(
  title: "Bài 5: Biến dòng và đo dòng điện AC",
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
#set text(font: "Times New Roman", size: 12.25pt, lang: "vi")
#set par(justify: true, leading: 0.76em)
#set math.equation(numbering: "(1)")
#show math.equation: set block(breakable: true)
#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.4pt + luma(170),
  zebra-fill: luma(249),
  smart-indent: true,
)

#let center-bold(body) = align(center)[#text(weight: "bold", size: 14pt)[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.7em)
  #align(center + horizon)[#text(weight: "bold", size: 10.5pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.76em)
  #body
]
#let image-note(body) = align(center)[
  #text(size: 10.1pt, style: "italic")[#body]
]
#let key-result(body) = block(
  width: 100%,
  inset: (x: 6pt, y: 5pt),
  stroke: 0.55pt + luma(130),
  radius: 2pt,
  fill: luma(248),
)[
  #set par(justify: false)
  #align(center)[#text(size: 13.2pt, weight: "bold")[#body]]
]
#let codebox(body) = block(width: 100%)[
  #set text(font: "Consolas", size: 6.45pt)
  #set par(leading: 0.5em)
  #body
]
#let flow-box(body) = block(
  width: 100%,
  inset: (x: 4pt, y: 5pt),
  stroke: 0.45pt + luma(145),
  radius: 2pt,
  fill: luma(248),
)[
  #set par(justify: false, leading: 0.62em)
  #align(center + horizon)[#text(size: 9.2pt)[#body]]
]
#let result-table(label, body) = table(
  columns: (1.95cm, 1fr),
  stroke: 0.7pt,
  inset: (x: 6pt, y: 6pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 5pt, fill: luma(245))[
    #center-bold[BẢNG KẾT QUẢ]
  ],
  [#label-cell[#label]],
  [#result-cell[#body]],
)

#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.12cm)
  #text(weight: "bold", size: 15.6pt)[BÀI 5: BIẾN DÒNG VÀ ĐO DÒNG ĐIỆN AC]
  #v(0.07cm)
  Giảng viên phụ trách: #teacher
]

#v(0.13cm)

#align(center)[Ngày: #date #h(0.7cm) Giờ: #time]

#v(0.1cm)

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

#v(0.1cm)

#grid(
  columns: (1.9cm, 1fr),
  row-gutter: 0.05cm,
  [#text(weight: "bold")[Thành viên:]],
  [- #text(weight: "bold")[Lương Hải Long] - MSSV: 22207056],

  [], [- #text(weight: "bold")[Nguyễn Trần Gia Huy] - MSSV: 24207118],
)

#v(0.12cm)

#result-table(
  [Câu hỏi chuẩn bị],
  [
    #text(
      weight: "bold",
    )[Câu 1. Nêu nguyên lý biến dòng và quan hệ giữa dòng sơ cấp với dòng thứ cấp.]

    Cuộn sơ cấp mắc nối tiếp với tải; một dây tải xuyên lõi được tính là $n_1=1$. Với biến dòng 5 A/5 mA, tỷ số biến dòng bằng 1000:
    $
      K_("CT")=n_2/n_1=I_1/I_2=1000,
      quad i_1(t)=K_("CT")i_2(t).
    $
    Điện trở gánh $R_L=1 " kΩ"$ đổi dòng thứ cấp thành điện áp $v_2(t)=i_2(t)R_L$. Khi sơ cấp đang có dòng, $R_L$ phải luôn nối với thứ cấp biến dòng.

    #align(center)[
      #image(
        "assets/so_do_giao_trinh_arduino.jpg",
        width: 100%,
        height: 4.6cm,
        fit: "contain",
        alt: "Sơ đồ giáo trình gồm tải đèn 220 V, biến dòng, điện trở gánh 1 kilo-ohm, mạch phân áp offset và Arduino A0-A1.",
      )
    ]
    #image-note[Hình 1: Sơ đồ kết nối biến dòng với Arduino theo giáo trình, gồm $R_L=1 " kΩ"$, $R_1=R_2=10 " kΩ"$ và $C_1=47 " µF"$.]

    #text(weight: "bold")[Câu 2. Vì sao phải bình phương khi tính RMS?]

    Tín hiệu AC đổi dấu nên trung bình đại số có thể bằng 0. Bình phương làm các mẫu âm và dương cùng đóng góp dương; lấy trung bình biểu diễn tác dụng nhiệt, sau đó căn bậc hai để kết quả trở về đơn vị ban đầu:
    $
      x_("RMS")=sqrt(1/N sum_(k=1)^N x_k^2),
      quad N=2024.
    $

    #text(
      weight: "bold",
    )[Câu 3. Làm thế nào lấy đủ 2024 mẫu trên Arduino mà không cần mảng?]

    Mỗi lượt $"loop"()$ lấy một mẫu, cộng $i_(2,k)^2$ vào $"sumIs2"$ và tăng $n$. Khi $n>=2024$, chương trình tính $I_(2,"RMS")=sqrt("sumIs2"/2024)$, in kết quả rồi đưa tổng và bộ đếm về 0.
  ],
)

#pagebreak()

#result-table(
  [Khảo sát hoạt động của biến dòng],
  [
    #align(center)[
      #image(
        "assets/oscilloscope_rms.jpg",
        width: 100%,
        height: 11.1cm,
        fit: "contain",
        alt: "Oscilloscope Tektronix hiển thị dạng xung hai cực của điện áp thứ cấp, cùng số đo RMS 57.23 mV và thẻ sinh viên hai thành viên.",
      )
    ]
    #image-note[Hình 2: Dạng sóng hai đầu $R_L$ trên Tektronix TBS 1000C; màn hình hiển thị $f=1.563 " kHz"$, $V_("pp")=512.0 " mV"$ và $V_(2,"RMS")=57.23 " mV"$.]

    Giá trị tần số tự động $1.563 " kHz"$ bám theo các xung nhọn hoặc ringing của tải LED, không được đồng nhất với tần số lưới $50 " Hz"$. Dạng sóng không phải hình sin vì
    $
      V_("pp")/V_(2,"RMS")=512.0/57.23=8.946
      != 2sqrt(2)=2.828.
    $
    Vì vậy, không suy ra RMS bằng $V_("pp")/(2sqrt(2))$; báo cáo dùng trực tiếp số đo RMS của máy hiện sóng. Dòng điện hiệu dụng hai phía và công suất tải theo công thức của giáo trình là
    $
      I_(2,"RMS")=V_(2,"RMS")/R_L
      =(57.23 " mV")/(1 " kΩ")=57.23 " µA",
    $
    $
      I_(1,"RMS")=K_("CT")I_(2,"RMS")=57.23 " mA",
      quad P_("RMS")=U_("RMS")I_(1,"RMS")=12.591 " W".
    $
    #key-result[$I_(2,"RMS")=57.23 " µA"; quad I_(1,"RMS")=57.23 " mA"; quad P_("RMS")=12.591 " W".$]
  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    Arduino đọc vi sai A0-A1, đổi sang điện áp thứ cấp rồi quy đổi lần lượt sang dòng thứ cấp và dòng sơ cấp. Hai ảnh Plotter dưới đây kiểm chứng đúng chuỗi xử lý này.

    #align(center)[
      #image(
        "assets/serial_plotter_v2.jpg",
        width: 100%,
        height: 7.1cm,
        fit: "contain",
        alt: "Arduino Serial Plotter hiển thị điện áp xung hai cực của thứ cấp biến dòng cùng mã đọc vi sai A0-A1.",
      )
    ]
    #image-note[Hình 3: Điện áp thứ cấp $v_2(t)$ theo mV trên Serial Plotter; mã nền đọc $"ADC"_("A0")-"ADC"_("A1")$ và chia cho 1024.]

    #align(center)[
      #image(
        "assets/serial_plotter_i1.jpg",
        width: 100%,
        height: 7.1cm,
        fit: "contain",
        alt: "Arduino Serial Plotter hiển thị dòng điện sơ cấp quy đổi từ điện áp thứ cấp, cùng mạch và thẻ sinh viên.",
      )
    ]
    #image-note[Hình 4: Dòng sơ cấp $i_1(t)$ sau khi áp dụng $i_2=v_2/R_L$ và $i_1=K_("CT")i_2$.]

    Với $R_L=K_("CT")=1000$, trị số $v_2$ theo mV bằng trị số $i_1$ theo mA; hai đồ thị có cùng hình dạng và trị số số học, nhưng khác đại lượng vật lý và đơn vị. Trong lần vẽ Serial Plotter, chương trình dùng $V_("REF")=4.9 " V"$ nên độ lượng tử điện áp là
    $
      q_V=V_("REF")/1024=4.9/1024=4.785 " mV/LSB",
    $
    tương ứng $q_("I1")=4.785 " mA/LSB"$ sau khi quy đổi qua CT.
  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    #text(weight: "bold")[Mã nguồn chương trình vẽ điện áp cuộn thứ cấp]

    Chương trình đầu tiên đọc hiệu hai kênh A0-A1 để khử mức offset, đổi mã ADC thành điện áp rồi xuất giá trị mV lên Serial Plotter. Đây là mã dùng để thu Hình 3.

    #codebox[
      ```cpp
      #define VREF 4.9 // Điện áp tham chiếu dùng trong lần đo Serial Plotter.

      const int analogInPin0 = A0; // A0 nhận tín hiệu CT cộng điện áp offset.
      const int analogInPin1 = A1; // A1 nhận riêng điện áp offset.

      void setup() {
        Serial.begin(115200); // Mở Serial Plotter ở tốc độ 115200 baud.
        analogReference(DEFAULT); // Dùng AVcc làm điện áp tham chiếu ADC.
      } // Kết thúc phần khởi tạo.

      void loop() {
        int Xn = analogRead(analogInPin0) - analogRead(analogInPin1); // Khử offset bằng phép đo vi sai.
        float vol = VREF * (Xn / 1024.0); // Đổi mã ADC có dấu thành điện áp thứ cấp, đơn vị V.
        float mvol = vol * 1000.0; // Đổi điện áp thứ cấp từ V sang mV.
        Serial.println(mvol, 3); // Gửi điện áp thứ cấp lên Serial Plotter.
      } // Kết thúc một lượt lấy mẫu.
      ```
    ]

    Hàm chuyển đổi từ mã ADC sang giá trị gửi lên Plotter là
    $
      v_(2,"mV")(X_n)=1000 V_("REF")/1024 dot X_n.
    $

    #v(0.06cm)
    #text(weight: "bold")[Mã nguồn chương trình vẽ dòng điện cuộn sơ cấp]

    Mã thứ hai giữ nguyên phần đọc điện áp, sau đó chia cho $R_L$ để có $i_2$ và nhân tỷ số CT để có $i_1$. Đây là mã dùng để thu Hình 4.

    #codebox[
      ```cpp
      #define VREF 4.9 // Điện áp tham chiếu dùng trong lần đo Serial Plotter.
      #define RL 1000.0 // Điện trở gánh RL = 1 kΩ.
      #define CT_RATIO 1000.0 // Tỷ số biến dòng 5 A/5 mA.

      const int analogInPin0 = A0; // A0 nhận tín hiệu CT cộng điện áp offset.
      const int analogInPin1 = A1; // A1 nhận riêng điện áp offset.

      void setup() {
        Serial.begin(115200); // Mở Serial Plotter ở tốc độ 115200 baud.
        analogReference(DEFAULT); // Dùng AVcc làm điện áp tham chiếu ADC.
      } // Kết thúc phần khởi tạo.

      void loop() {
        int Xn = analogRead(analogInPin0) - analogRead(analogInPin1); // Khử offset bằng phép đo vi sai.
        float vol = VREF * (Xn / 1024.0); // Đổi mã ADC có dấu thành điện áp thứ cấp, đơn vị V.
        float i2 = vol / RL; // Tính dòng tức thời thứ cấp theo i2 = v2/RL.
        float i1 = i2 * CT_RATIO; // Quy đổi dòng thứ cấp về dòng sơ cấp, đơn vị A.
        Serial.println(i1, 3); // Gửi dòng sơ cấp lên Serial Plotter.
      } // Kết thúc một lượt lấy mẫu.
      ```
    ]

    Quan hệ của hàm chuyển đổi trong chương trình là
    $
      i_1(X_n)=K_("CT")/R_L dot V_("REF")/1024 dot X_n.
    $
    Với $K_("CT")=R_L=1000$, hệ số $K_("CT")/R_L=1 " A/V"$. Vì vậy dạng sóng dòng sơ cấp giữ nguyên hình dạng điện áp thứ cấp và chỉ thay đổi thang đo, đơn vị.

  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    #text(weight: "bold")[Phương pháp RMS và lưu đồ lấy 2024 mẫu]

    Với một tín hiệu AC đối xứng, trung bình đại số có thể bằng không dù tín hiệu vẫn sinh công suất trên tải. Bình phương làm mọi mẫu âm và dương cùng đóng góp dương; phép lấy trung bình biểu diễn tác dụng năng lượng; căn bậc hai cuối cùng đưa kết quả trở lại đúng đơn vị của đại lượng ban đầu.

    Định nghĩa liên tục và dạng rời rạc dùng trong Arduino là
    $
      x_("RMS")=sqrt(1/T integral_(t_0)^(t_0+T) x^2(t) dif t),
    $
    $
      x_("RMS")=sqrt(1/N sum_(k=1)^N x_k^2),
      quad N=2024.
    $
    Ý nghĩa vật lý được thấy trực tiếp trên điện trở:
    $
      P_R=1/T integral_(t_0)^(t_0+T) i^2(t)R dif t
      =I_("RMS")^2R.
    $
    Vì thế, $I_("RMS")$ là dòng DC tương đương tạo cùng công suất nhiệt trên cùng điện trở. Với chương trình đang dùng:
    $
      I_(2,"RMS")=sqrt(1/2024 sum_(k=1)^2024 (V_("REF")X_k/(1024R_L))^2),
    $
    $
      I_(1,"RMS")=K_("CT")I_(2,"RMS"),
      quad P_("RMS")=U_("RMS")I_(1,"RMS").
    $

    #text(weight: "bold")[Luồng lấy đủ 2024 mẫu mà không cần mảng]

    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr),
      column-gutter: 0.08cm,
      [#flow-box[$X_k="ADC"_("A0")-"ADC"_("A1")$]],
      [#align(center + horizon)[$arrow.r$]],
      [#flow-box[$v_(2,k)=V_("REF")X_k/1024$]],
      [#align(center + horizon)[$arrow.r$]],
      [#flow-box[$i_(2,k)=v_(2,k)/R_L$]],
    )
    #v(0.08cm)
    #align(center)[$arrow.b$]
    #v(0.08cm)
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr),
      column-gutter: 0.08cm,
      [#flow-box[$"sumIs2" arrow.l "sumIs2"+i_(2,k)^2$]],
      [#align(center + horizon)[$arrow.r$]],
      [#flow-box[$n arrow.l n+1$; nếu $n<2024$ thì lặp]],
      [#align(center + horizon)[$arrow.r$]],
      [#flow-box[Nếu $n>=2024$: căn RMS, quy đổi, in và reset]],
    )

    Biến $"sumIs2"$ chỉ giữ tổng lũy kế, nên bộ nhớ tăng theo $O(1)$ thay vì phải lưu một mảng 2024 phần tử. Không dùng $"delay"()$ để vòng lặp tiếp tục lấy mẫu nhanh nhất có thể. Sau mỗi cửa sổ, cả tổng và bộ đếm được đưa về 0, bảo đảm cửa sổ sau không chứa dữ liệu cũ.
  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    #text(
      weight: "bold",
    )[Chương trình tính giá trị RMS dòng điện sơ cấp, thứ cấp và công suất tải AC]

    #text(
      weight: "bold",
    )[Mã nguồn nạp thực tế, giữ đúng hằng số, phép tính và chuỗi in trong ảnh; chú thích tiếng Việt giải thích từng dòng lệnh. Hai dòng khai báo $"void setup"$ và $"void loop"$ không cần diễn giải riêng theo yêu cầu của giảng viên.]

    #codebox[
      ```cpp
      #include <math.h> // Thư viện dùng hàm sqrt().

      #define VREF 5.06f // Điện áp AVcc đo thực tế, đơn vị V.

      const int PIN_SIGNAL = A0; // A0: tín hiệu CT cộng điện áp offset.
      const int PIN_OFFSET = A1; // A1: chỉ chứa điện áp offset.
      const int N = 2024; // Số mẫu của một cửa sổ RMS.
      const float RL = 1000.0f; // Điện trở gánh RL = 1 kΩ.
      const float KCT = 1000.0f; // Tỷ số dòng CT: 5 A/5 mA.
      const float U = 220.0f; // Điện áp hiệu dụng của tải, đơn vị V.

      double sumIs2 = 0.0; // Tổng bình phương dòng điện thứ cấp.
      int n = 0; // Số mẫu đã tích lũy.

      void setup() {
        Serial.begin(115200); // Mở Serial Monitor ở tốc độ 115200 baud.
        analogReference(DEFAULT); // Dùng AVcc làm điện áp tham chiếu ADC.
      } // Kết thúc phần khởi tạo.

      void loop() {
        int Xn = analogRead(PIN_SIGNAL) - analogRead(PIN_OFFSET); // Khử offset.
        float vol = VREF * ((float)Xn / 1024.0f); // Điện áp thứ cấp.
        float Is = vol / RL; // Dòng tức thời phía thứ cấp.

        sumIs2 += (double)Is * Is; // Cộng bình phương để triệt dấu.
        n++; // Tăng số mẫu đã lấy.

        if (n >= N) { // Chỉ tính khi đã lấy đủ 2024 mẫu.
          float IsRMS = (float)sqrt(sumIs2 / (double)N); // RMS thứ cấp.
          float IpRMS = IsRMS * KCT; // RMS sơ cấp.
          float S = U * IpRMS; // Tính công suất P theo giáo trình, đơn vị W.

          Serial.print("Is_RMS(mA)="); // In nhãn dòng RMS thứ cấp.
          Serial.print(IsRMS * 1000.0f, 3); // In dòng thứ cấp theo mA.
          Serial.print("; Ip_RMS(A)="); // In nhãn dòng RMS sơ cấp.
          Serial.print(IpRMS, 4); // In dòng sơ cấp theo A.
          Serial.print("; P(Watt)="); // In nhãn công suất theo W.
          Serial.println(S, 3); // In công suất và kết thúc dòng.

          sumIs2 = 0.0; // Xóa dữ liệu cửa sổ cũ.
          n = 0; // Bắt đầu cửa sổ 2024 mẫu mới.
        } // Kết thúc khối xử lý khi đủ mẫu.
      } // Kết thúc một lượt lấy mẫu.
      ```
    ]

  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    #text(weight: "bold")[Kết quả khi bóng đèn sáng]

    #align(center)[
      #image(
        "assets/rms_tai_on.jpg",
        width: 100%,
        height: 12.0cm,
        fit: "contain",
        alt: "Arduino IDE và Serial Monitor hiển thị dòng RMS cùng công suất khoảng 12 đến 13, có mạch, bóng LED 15 W và hai thẻ sinh viên.",
      )
    ]
    #image-note[Hình 5: Tải LED sáng; Serial Monitor hiển thị ổn định các cửa sổ RMS với $N=2024$, đồng thời ảnh cho thấy mã nguồn, Arduino Nano, mạch biến dòng, bóng đèn và hai thẻ sinh viên.]

    Đọc 46 dòng nhìn rõ trong ảnh thu được $P$ từ $12.163$ đến $13.069 " W"$, trung bình $P_("ON,TB")=12.653 " W"$ và độ lệch chuẩn khoảng $0.165 " W"$. Suy ra
    $
      I_(1,"RMS,TB")=P_("ON,TB")/220=57.515 " mA",
      quad I_(2,"RMS,TB")=57.515 " µA".
    $

    #table(
      columns: (1.35fr, 1fr, 1fr, 1fr),
      stroke: 0.45pt,
      inset: 4pt,
      align: center + horizon,
      table.cell(fill: luma(242))[#text(weight: "bold")[Nguồn số liệu]],
      table.cell(fill: luma(242))[#text(weight: "bold")[$I_(2,"RMS")$]],
      table.cell(fill: luma(242))[#text(weight: "bold")[$I_(1,"RMS")$]],
      table.cell(fill: luma(242))[#text(weight: "bold")[$P_("RMS")$]],
      [Oscilloscope], [57.230 µA], [57.230 mA], [12.591 W],
      [Arduino - tải ON], [57.515 µA], [57.515 mA], [12.653 W],
    )

    Sai lệch tương đối giữa Arduino và oscilloscope là
    $
      epsilon_P=(12.653-12.591)/12.591 times 100%=0.50%.
    $
    #key-result[Arduino và oscilloscope lệch khoảng $0.50%$; khi tải sáng, công suất đo được ổn định quanh $P=12.65 " W"$.]

    So với công suất danh định $15 " W"$ ghi trên bóng đèn, giá trị trung bình đo được thấp hơn $2.347 " W"$; sai lệch tương đối là $epsilon_(15 "W")=(12.653-15)/15 times 100%=-15.65%$.
  ],
)

#pagebreak()

#result-table(
  [Thiết bị đo dòng điện AC],
  [
    #text(weight: "bold")[Kết quả tại thời điểm chuyển mạch tải ON/OFF]

    #align(center)[
      #image(
        "assets/rms_chuyen_mach_off.jpg",
        width: 100%,
        height: 12.0cm,
        fit: "contain",
        alt: "Serial Monitor ghi lại quá trình tắt tải: công suất từ khoảng 12.8 watt giảm qua một cửa sổ 2.994 watt rồi ổn định khoảng 0.7 đến 0.8 watt.",
      )
    ]
    #image-note[Hình 6: Thời điểm tắt tải được ghi ngay trên Serial Monitor: $12.792 arrow.r 2.994 arrow.r 0.707 " W"$, sau đó ổn định trong khoảng $0.707$ đến $0.803 " W"$.]

    Ảnh không cho thấy hiện tượng giảm từ từ. Chỉ có một cửa sổ trung gian $P_("tr")=2.994 " W"$ vì cửa sổ 2024 mẫu đó chứa cả mẫu trước và sau thời điểm tắt. Với $P_("ON,TB")=12.653 " W"$ và $P_("OFF,TB")=0.765 " W"$, tỉ lệ gần đúng của phần mẫu ON trong cửa sổ chuyển tiếp là
    $
      alpha=(P_("tr")^2-P_("OFF")^2)/(P_("ON")^2-P_("OFF")^2)
      =(2.994^2-0.765^2)/(12.653^2-0.765^2)=5.25%.
    $
    Cửa sổ kế tiếp đã ổn định ở trạng thái OFF, chứng tỏ hai lệnh reset $"sumIs2=0.0"$ và $"n=0"$ hoạt động đúng; dữ liệu tải sáng không tiếp tục rò sang các cửa sổ sau.

    Từ 24 dòng ổn định sau khi tắt:
    $
      P_("OFF,TB")=0.765 " W",
      quad I_(1,"RMS,OFF")=3.479 " mA".
    $
    $
      I_(2,"RMS,OFF")=3.479 " µA".
    $
    Điện áp thứ cấp tương đương khi OFF chỉ khoảng $3.479 " mV"$, nhỏ hơn một bước ADC $q_V=4.941 " mV"$. Giá trị nền $0.765 " W"$ chủ yếu do lượng tử hóa ADC, nhiễu và sai lệch offset giữa A0 với A1.
  ],
)
