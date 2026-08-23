#import "../../public-image.typ": public-image
#let image-element = image
#let image = public-image

#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "05/08/2026"
#let time = "7g30"
#let practice-session = "1A"

#let ink = rgb("#111111")
#let gray-1 = luma(98%)
#let gray-2 = luma(94%)
#let rule = 0.65pt + ink

#set document(
  title: "Bài 7: Đo nhiệt độ và ảnh hưởng của nhiệt độ lên đo lường",
  author: "Lương Hải Long, Nguyễn Trần Gia Huy",
)
#set page(
  paper: "a4",
  margin: (top: 1.3cm, bottom: 1.55cm, left: 1.55cm, right: 1.55cm),
  footer: context [
    #set text(size: 9.5pt, style: "italic", fill: ink)
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[Chương trình Chất Lượng Cao]],
      [#align(right)[#counter(page).display()]],
    )
  ],
)
#set text(font: "Times New Roman", size: 12.5pt, lang: "vi", fill: ink)
#set par(justify: true, leading: 0.78em)
#set figure.caption(separator: [: ])
#show figure.caption: set text(weight: "bold", size: 10.2pt, fill: ink)

#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.55pt + luma(110),
  radius: 2pt,
  fill: luma(98%),
  zebra-fill: luma(95%),
  smart-indent: true,
)

#let center-bold(body) = align(center)[
  #text(weight: "bold", size: 14pt, fill: ink)[#body]
]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.70em)
  #align(center + horizon)[#text(
    weight: "bold",
    size: 10.5pt,
    fill: ink,
  )[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.78em)
  #body
]
#let key-result(body) = block(
  width: 100%,
  inset: (x: 7pt, y: 5pt),
  stroke: rule,
  fill: gray-1,
  radius: 1.5pt,
)[
  #align(center)[#text(weight: "bold")[#body]]
]
#let codebox(body) = block(
  width: 100%,
  inset: (x: 5pt, y: 5pt),
  stroke: 0.55pt + luma(120),
  fill: gray-1,
  radius: 2pt,
  breakable: true,
)[
  #set text(font: ("Cascadia Mono", "Consolas"), size: 7.15pt)
  #set par(justify: false, leading: 0.60em)
  #body
]
#let photo(path, caption, height: auto) = figure(
  block(width: 100%, inset: 3pt, stroke: 0.5pt + ink)[
    #align(center)[#image(path, width: 100%, height: height, fit: "contain")]
  ],
  kind: image-element,
  supplement: [Hình],
  caption: caption,
  placement: none,
)

#align(center)[
  #text(weight: "bold", size: 16pt, fill: ink)[BÁO CÁO THỰC HÀNH]
  #v(0.12cm)
  #text(weight: "bold", size: 15.5pt, fill: ink)[
    BÀI 7: ĐO NHIỆT ĐỘ VÀ ẢNH HƯỞNG CỦA NHIỆT ĐỘ LÊN ĐO LƯỜNG
  ]
  #v(0.08cm)
  Giảng viên phụ trách: #teacher
]

#v(0.14cm)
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

#v(0.11cm)
#grid(
  columns: (1.9cm, 1fr),
  row-gutter: 0.05cm,
  [#text(weight: "bold")[Thành viên:]],
  [- #text(weight: "bold")[Lương Hải Long] - MSSV: 22207056],

  [], [- #text(weight: "bold")[Nguyễn Trần Gia Huy] - MSSV: 24207118],
)

#v(0.14cm)

#table(
  columns: (1.75cm, 1fr),
  stroke: rule,
  inset: (x: 6pt, y: 6pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 5pt, fill: gray-2)[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Câu hỏi chuẩn bị]],
  [#result-cell[
    #text(weight: "bold")[So sánh điện trở nhiệt và cặp nhiệt điện]

    Điện trở nhiệt, đặc biệt là NTC, có độ nhạy lớn quanh nhiệt độ phòng, giá thành thấp và dễ ghép với cầu chia áp để đưa thẳng vào ADC. Hạn chế chính là quan hệ $R(T)$ phi tuyến, miền đo hẹp hơn, cần nguồn kích và có sai số tự sinh nhiệt. Vì vậy phép đo phải dùng dòng nhỏ và phải hiệu chuẩn các tham số $R_25$, $B_25$.

    Cặp nhiệt điện tạo sức điện động theo hiệu ứng Seebeck nên không cần nguồn kích tại đầu đo, chịu được nhiệt độ rất cao, bền và đáp ứng nhanh. Tuy nhiên điện áp ra chỉ ở mức milivôn, độ nhạy thấp hơn NTC, cần khuếch đại nhiễu thấp và bù mối nối lạnh. Trong bài này NTC phù hợp để đo nhiệt độ môi trường quanh phòng; cặp nhiệt điện phù hợp hơn khi miền nhiệt độ rộng hoặc nhiệt độ cao.
  ]],

  [#label-cell[Điện trở nhiệt NTC]],
  [#result-cell[
    #text(weight: "bold")[Thông số và mô hình đo]

    Mạch được lắp theo giáo trình với $R_1=10 " kΩ"$, NTC có $R_25=10 " kΩ"$, $B_25=3435 " K"$ và hệ số tản nhiệt $delta_("th") >= 2 " mW/°C"$. Nguồn danh định là 5 V; giá trị tham chiếu ADC đã hiệu chuẩn và dùng trong chương trình là $V_("REF")=4.55 " V"$.

    Với NTC ở nhánh dưới của cầu chia áp:
    $
      V_t=V_("REF") R_t/(R_1+R_t),
      quad R_t=R_1 V_t/(V_("REF")-V_t).
    $

    Từ phương trình B của điện trở nhiệt:
    $
      R_t=R_25 exp[B_25(1/T_K-1/T_25)],
    $
    suy ra hàm tính nhiệt độ được dùng trong code:
    $
      T_K=[1/T_25+ln(R_t/R_25)/B_25]^(-1),
      quad T=T_K-273.15.
    $

    #text(weight: "bold")[Kết quả đo và tính toán]

    Ảnh đo cho $V_t=2.375 " V"$. Thay $V_("REF")=4.55 " V"$:
    $
      R_t=10000 dot 2.375/(4.55-2.375)
      =10919.5 " Ω" approx 10.920 " kΩ",
    $
    $
      T_K=[1/298.15+ln(10919.5/10000)/3435]^(-1)
      =295.891 " K",
    $
    $
      T=295.891-273.15=22.74 " °C".
    $

    #key-result[$V_t=2.375 " V"; quad R_t=10.920 " kΩ"; quad T=22.74 " °C".$]

  ]],

  [#label-cell[Hệ số nhiệt và tự sinh nhiệt]],
  [#result-cell[
    Hệ số nhiệt tức thời được xác định bằng đạo hàm logarit của phương trình B:
    $
      alpha(T)=1/R_t dot (dif R_t)/(dif T)=-B_25/T_K^2.
    $
    Tại $T_K=295.891 " K"$:
    $
      alpha=-3435/(295.891)^2=-0.03923 " K"^(-1)
      =-3.923 "%/°C".
    $
    Theo dạng tuyến tính hóa (7.2), hệ số trung bình từ $25 " °C"$ đến nhiệt độ đang đo còn được kiểm tra bởi:
    $
      alpha_("tb")=(R_t/R_25-1)/(T-25)
      =(10919.5/10000-1)/(22.7407-25)
      =-0.04070 " K"^(-1).
    $
    Hai cách tính cho kết quả gần nhau; sai khác xuất hiện vì $R(T)$ của NTC là hàm mũ, còn (7.2) là mô hình tuyến tính trên một khoảng nhiệt độ. Dấu âm xác nhận linh kiện thuộc loại NTC: nhiệt độ tăng thì điện trở giảm.

    Dòng qua cầu chia và công suất trên NTC:
    $
      I_t=(V_("REF")-V_t)/R_1
      =(4.55-2.375)/10000=0.2175 " mA",
    $
    $
      P_t=V_t I_t=2.375 times 0.2175=0.5166 " mW".
    $
    Ở trạng thái xác lập, từ $P_t=delta_("th")(T-T_A)$ và $delta_("th") >= 2 " mW/°C"$:
    $
      Delta T=T-T_A=P_t/delta_("th") <= 0.5166/2=0.258 " °C".
    $
    Đây là sai số tự sinh nhiệt cực đại theo giới hạn tản nhiệt đã cho; giá trị nhỏ cho thấy dòng kích cầu chia phù hợp với phép đo quanh nhiệt độ phòng.
  ]],

  [#label-cell[Đo nhiệt độ bằng Arduino]],
  [#result-cell[
    Trong chương trình số 2, ADC 10 bit được lấy trung bình $N=100$ mẫu đúng như ảnh `IMG_1910`. Sau mỗi lần chuyển kênh, chương trình đọc bỏ một mẫu để tụ lấy mẫu ổn định:
    $
      overline(n_x)=1/N sum_(k=1)^N n_x[k],
      quad V_x=V_("REF") overline(n_x)/1024.
    $
    Với kênh A1:
    $
      R_t=R_1 overline(n_("NTC"))/(1024-overline(n_("NTC"))),
    $
    sau đó áp dụng phương trình B để tính $T$. Luồng xử lý là:
    $
      "A1" arrow overline(n_("NTC")) arrow V_t arrow R_t arrow T.
    $
    Serial Monitor trong bước kiểm tra riêng NTC cho kết quả ổn định khoảng $V_t=2.35$--$2.37 " V"$, $R_t=10.7$--$10.9 " kΩ"$ và $T=22.9$--$23.2 " °C"$.
  ]],

  [#label-cell[Chương trình số 2 — phần 2.b]],
  [#result-cell[
    #text(weight: "bold")[Mã nguồn đo riêng nhiệt độ tức thời trên NTC]

    Chương trình thực hiện độc lập chuỗi $"A1" arrow overline(n_("NTC")) arrow V_t arrow R_t arrow T$ rồi in ba đại lượng $V_t$, $R_t$ và $T$. Toàn bộ khai báo hằng số, hàm lấy trung bình, kiểm tra lỗi mạch và phép đổi kelvin sang độ C được trình bày đầy đủ; comment `//` chỉ giải thích và không thay đổi lệnh chạy.

    #codebox[
      #raw(read("code_so_2_ntc_chu_thich.ino"), lang: "cpp", block: true)
    ]
  ]],

  [#label-cell[Độ nhạy ACS712 theo nhiệt độ]],
  [#result-cell[
    Từ bốn điểm trên đồ thị của giáo trình $A(-40;181.7)$, $B(25;185.1)$, $C(85;186.0)$ và $D(150;184.7)$, mỗi đoạn được nội suy bởi $S(T)=m T+b$ với:
    $
      m=(S_2-S_1)/(T_2-T_1),
      quad b=S_1-m T_1.
    $
    Các hệ số của ba đoạn được tính trực tiếp:
    $
      m_("AB")=(185.1-181.7)/(25-(-40))=0.0523077,
      quad b_("AB")=185.1-0.0523077 times 25=183.7923,
    $
    $
      m_("BC")=(186.0-185.1)/(85-25)=0.015,
      quad b_("BC")=185.1-0.015 times 25=184.725,
    $
    $
      m_("CD")=(184.7-186.0)/(150-85)=-0.020,
      quad b_("CD")=186.0-(-0.020) times 85=187.700.
    $
    Chương trình giới hạn miền làm việc từ $-25 " °C"$ đến $150 " °C"$ và sử dụng:
    $
      S(T)=cases(
        0.0523077T+183.7923, & -25 <= T < 25,
        0.015T+184.725, & 25 <= T < 85,
        -0.020T+187.700, & 85 <= T <= 150,
      ) " mV/A".
    $
    Tại nhiệt độ tính từ phép đo $T=22.74 " °C"$:
    $
      S(22.74)=0.0523077 times 22.74+183.7923
      =184.982 " mV/A".
    $
  ]],

  [#label-cell[Chương trình số 3 — phần 2.d]],
  [#result-cell[
    #text(
      weight: "bold",
    )[Mã nguồn đo dòng điện ACS712 tự hiệu chỉnh theo nhiệt độ]

    Đây là đúng phiên bản trong `code su dung hom nay.txt`: chương trình số 2 được mở rộng thêm kênh A0, hàm $S(T)$ ba đoạn và phép tính dòng Hall. Số mẫu được tăng từ 100 lên $N=500$ để giảm dao động ngẫu nhiên của tín hiệu Hall nhỏ. Các chú thích tiếng Việt bắt đầu bằng `//` chỉ giải thích chức năng; hằng số, biểu thức tính và chuỗi in Serial được giữ nguyên.

    Luồng đo hoàn chỉnh:
    $
      "A1" arrow T arrow S(T),
      quad "A0" arrow V_h,
      quad (V_h,V_q,S) arrow I.
    $

    #codebox[
      #raw(read("code_bai7_chu_thich.ino"), lang: "cpp", block: true)
    ]
  ]],

  [#label-cell[Kết quả đo dòng tự hiệu chỉnh]],
  [#result-cell[
    Điện áp Hall được đổi từ ADC theo $V_h=V_("REF")overline(n_("ACS"))/1024$. Với độ nhạy tính theo nhiệt độ, dòng điện tải là:
    $
      I_("signed")=(V_h-V_q)/(S(T)/1000),
      quad I=abs(I_("signed")),
    $
    trong đó $V_q=2.300 " V"$. Hàm trị tuyệt đối được dùng vì mục tiêu của bài là hiển thị độ lớn dòng tải, không phụ thuộc chiều đặt cảm biến.

    Ảnh Serial của chương trình tích hợp cho thấy nhiệt độ khoảng $22.3$--$22.5 " °C"$, độ nhạy khoảng $184.96$--$184.97 " mV/A"$ và dòng điện dao động khoảng $0.076$--$0.084 " A"$. Với tải $R_L=68 " Ω"$ và nguồn 5 V, giá trị đối chiếu lý thuyết:
    $
      I_("lt")=5/68=0.07353 " A"=73.53 " mA".
    $
    Chọn giá trị đại diện $I_("đo") approx 0.079 " A"$, sai lệch tương đối:
    $
      epsilon_I=abs(I_("đo")-I_("lt"))/I_("lt") times 100%
      approx 7.44%.
    $
    Dao động còn lại chủ yếu đến từ điện áp lệch $V_q$, nhiễu ADC và việc tín hiệu Hall chỉ chênh điện áp tĩnh khoảng vài chục milivôn. Việc lấy trung bình 500 mẫu và bù $S(T)$ giúp kết quả ổn định hơn so với dùng một hằng số độ nhạy cố định.

    #key-result[$T approx 22.4 " °C"; quad S approx 184.97 " mV/A"; quad I approx 0.079 " A".$]

  ]],

  [#label-cell[Độ phân giải và bất định]],
  [#result-cell[
    Một mức lượng tử của ADC 10 bit ứng với:
    $
      q_V=V_("REF")/1024=4.55/1024=4.443 " mV/LSB".
    $
    Tại $T=22.74 " °C"$, $S=184.982 " mV/A"$, nên một LSB tương đương biến thiên dòng:
    $
      q_I=q_V/(S/1000)=4.443/184.982=0.02402 " A/LSB"
      =24.02 " mA/LSB".
    $
    Với dòng tải lý thuyết $I_("lt")=73.53 " mA"$, độ lệch điện áp Hall chỉ là:
    $
      Delta V_h=S I_("lt")/1000=13.60 " mV"
      approx 3.06 " LSB".
    $
    Vì tín hiệu chỉ khoảng ba mức ADC, trung bình 500 mẫu là cần thiết. Nếu nhiễu mẫu độc lập có độ lệch chuẩn $sigma$, độ lệch chuẩn của giá trị trung bình giảm theo:
    $
      sigma_(overline(n))=sigma/sqrt(500).
    $
    Với $s=S/1000$ và $Delta V=V_h-V_q$, mô hình truyền bất định bậc nhất của $I=abs(Delta V)/s$ là:
    $
      u_I^2 approx (u_(Delta V)/s)^2
      +(abs(Delta V)u_s/s^2)^2,
      quad u_(Delta V)^2=u_(V_h)^2+u_(V_q)^2.
    $
    Do đó hiệu chỉnh $S(T)$ không loại bỏ sai số offset $V_q$. Hàm `fabsf()` trong code số 3 chỉ trả độ lớn dòng điện và làm mất thông tin chiều; khi kiểm tra đấu dây cần xem thêm dấu của $I_("signed")$.
  ]],

  [#label-cell[Nhận xét]],
  [#result-cell[
    Hai chương trình tách riêng đúng tiến trình của giáo trình: chương trình số 2 kiểm chứng phép đo NTC và chương trình số 3 dùng nhiệt độ vừa đo để chọn $S(T)$ trước khi tính dòng ACS712. NTC có hệ số nhiệt âm và sai số tự sinh nhiệt ước lượng không vượt quá $0.258 " °C"$. Dòng đo được cùng bậc và gần giá trị lý thuyết của tải 68 Ω; sai lệch còn lại phù hợp với giới hạn của ACS712-05B, offset $V_q$ và ADC 10 bit khi tín hiệu hữu ích chỉ khoảng ba LSB.
  ]],
)

#pagebreak()

#align(center)[
  #text(weight: "bold", size: 15pt, fill: ink)[MINH CHỨNG THỰC NGHIỆM]
]
#v(0.20cm)
#figure(
  image(
    "assets/img_1908.jpg",
    width: 100%,
    height: 20.8cm,
    fit: "contain",
  ),
  kind: image-element,
  supplement: [Hình],
  caption: [Ảnh gốc toàn phần khi đo điện áp cầu chia NTC; VOM hiển thị 2,375 V, đồng thời thấy rõ Arduino Nano, ACS712 và thẻ sinh viên.],
  placement: none,
)

#set page(
  paper: "a4",
  flipped: true,
  margin: (top: 1.0cm, bottom: 1.25cm, left: 1.0cm, right: 1.0cm),
)
#pagebreak()

#align(center)[
  #text(weight: "bold", size: 15pt, fill: ink)[MINH CHỨNG CHƯƠNG TRÌNH SỐ 2]
]
#v(0.16cm)
#figure(
  image(
    "assets/img_1910.jpg",
    width: 100%,
    height: 16.4cm,
    fit: "contain",
  ),
  kind: image-element,
  supplement: [Hình],
  caption: [Ảnh gốc toàn phần khi kiểm tra riêng NTC: Arduino IDE, Serial Monitor, bo mạch và hai thẻ sinh viên đều được giữ trọn khung.],
  placement: none,
)

#pagebreak()

#figure(
  image(
    "assets/img_1913.jpg",
    width: 100%,
    height: 16.4cm,
    fit: "contain",
  ),
  kind: image-element,
  supplement: [Hình],
  caption: [Ảnh gốc toàn phần của mạch NTC--ACS712 với tải 68 Ω; Serial Monitor hiển thị đồng thời $V_t$, $R_t$, $T$, $V_h$, $S$ và $I$.],
  placement: none,
)

#v(0.20cm)
#align(center)[#text(weight: "bold", size: 11pt)[#raw(
  "*********** HẾT ***********",
)]]
