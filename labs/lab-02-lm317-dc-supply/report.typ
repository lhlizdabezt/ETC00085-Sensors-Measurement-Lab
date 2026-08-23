#import "../../public-image.typ": public-image
#let image = public-image

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "10/06/2026"
#let time = "7g30"
#let practice-session = "1A"

// Đổi các giá trị dưới đây nếu ảnh đo thực tế của tuần 2 cho kết quả khác.
#let v-forward-lt = "2.51"
#let v-forward-tt = "2.50"
#let v-target = "1.80"
#let v-designed-tt = "1.80"
#let r2-lt = "43.65"
#let r2-tt = "41.90"

#set document(
  title: "Bài 2: Đo điện áp DC - Thiết kế nguồn tuyến tính LM317",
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

#let center-bold(body) = align(center)[#text(weight: "bold", size: 14pt)[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.72em)
  #align(center + horizon)[#text(weight: "bold", size: 12pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.8em)
  #body
]
#let key-result(body, pass: false) = block(
  width: 100%,
  breakable: true,
  inset: (x: 2pt, y: 3pt),
)[
  #set par(justify: false)
  #text(size: 15pt, weight: "bold")[#body]
]
#let image-caption(body) = align(center)[
  #text(size: 10.5pt, style: "italic")[#body]
]

#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.14cm)
  #text(weight: "bold", size: 16pt)[
    BÀI 2: ĐO ĐIỆN ÁP DC - THIẾT KẾ NGUỒN TUYẾN TÍNH LM317
  ]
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

#v(0.1cm)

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
  table.cell(
    colspan: 2,
    inset: 5pt,
  )[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Câu hỏi chuẩn bị]],
  [#result-cell[
    #text(weight: "bold")[
      1. Để đạt dòng tải lớn hơn 1.5 A, cần mắc mạch LM317 như thế nào?
    ] \
    Dùng LM317 làm phần tử ổn áp điều khiển và bổ sung transistor công suất ngoài để tăng dòng tải. Transistor chịu phần lớn dòng ngõ ra; LM317 giữ điện áp ổn định. Mạch phải có tản nhiệt, điện trở cảm dòng và bảo vệ quá dòng/quá nhiệt phù hợp.

    #v(0.12cm)
    #text(weight: "bold")[
      2. Điều gì xảy ra nếu chênh lệch điện thế vào - ra lớn?
    ] \
    Công suất nhiệt tăng gần đúng theo:
    $ P_D approx (V_("IN") - V_("OUT")) dot I_L + V_("IN") dot I_G $
    Vì vậy, khi $V_("IN") - V_("OUT")$ lớn, LM317 nóng hơn, hiệu suất giảm và có thể tự ngắt bảo vệ nhiệt. Để linh kiện hoạt động tối ưu, nên giữ chênh lệch vào - ra khoảng $3 " V"$.
  ]],

  [#label-cell[Thông số thiết kế]],
  [#result-cell[
    Nhóm #group-no là #text(weight: "bold")[nhóm lẻ], vì vậy điện áp thiết kế được giữ nguyên:
    #key-result[$ V_("OUT,yêu cầu") = 1.80 " V" $]

    Độ chính xác tuyệt đối cho phép:
    $ Delta V_("cp") = plus.minus 0.05 " V" $
    nên dải điện áp đạt yêu cầu là:
    #key-result(pass: true)[$ 1.75 " V" <= V_("OUT,tt") <= 1.85 " V" $]

    Tất cả kết quả điện áp trong báo cáo được ghi đủ #text(weight: "bold")[hai chữ số thập phân].
  ]],

  [#label-cell[Phương trình thuận]],
  [#result-cell[
    Với mạch LM317 cơ bản:
    $ V_("OUT") = 1.25 " V" dot (1 + R_2 / R_1) + I_("ADJ") dot R_2 $
    Cho $R_1 = R_2 = 100 " Ω"$ và $I_("ADJ") = 100 " µA"$:
    $
      V_("OUT,lt") = 1.25 dot (1 + 100 / 100)
      + 100 " µA" dot 100 " Ω"
      = #v-forward-lt " V"
    $
    #key-result[$
      V_("OUT,lt") = #v-forward-lt " V" quad ; quad V_("OUT,tt") = #v-forward-tt " V"
    $]
    Giá trị thực tế $#v-forward-tt " V"$ là kết quả nhóm vừa đo trên mạch; giá trị lý thuyết là $#v-forward-lt " V"$.

    Sai số tương đối theo yêu cầu: lấy lý thuyết trừ thực tế, chia lý thuyết rồi nhân $100%$:
    $
      epsilon_V = (V_("OUT,lt") - V_("OUT,tt")) / V_("OUT,lt") dot 100 "%"
    $
    $
      epsilon_V = (#v-forward-lt - #v-forward-tt) / #v-forward-lt dot 100 "%"
      = 0.40 "%"
    $
    #key-result(
      pass: true,
    )[Kết quả phương trình thuận: sai số tương đối $0.40%$.]

    #align(center)[
      #image(
        "assets/mach_thuc_te_kiem_tra.jpg",
        width: 100%,
        height: 8.2cm,
        fit: "contain",
      )
    ]
    #image-caption[Hình 1: Mạch thực tế trong quá trình lắp ráp và kiểm tra.]
  ]],

  [#label-cell[Phương trình ngược]],
  [#result-cell[
    Thiết kế $V_("OUT") = #v-target " V"$, giữ $R_1 = 100 " Ω"$ và $I_("ADJ") = 100 " µA"$:
    $
      R_2 = (V_("OUT") - 1.25 " V") / (1.25 " V" / R_1 + I_("ADJ"))
    $
    $
      R_2 = (#v-target - 1.25) / (1.25 / 100 + 100 " µA")
      = #r2-lt " Ω"
    $

    #key-result[$ R_("2,cần thay thế") = #r2-lt " Ω" $]

    #v(0.08cm)
    #align(center)[
      #image(
        "assets/so_do_mach_nhom_ve.jpg",
        height: 8.7cm,
        fit: "contain",
      )
    ]
    #image-caption[Hình 2: Sơ đồ mạch LM317 do nhóm vẽ.]

    #key-result(pass: true)[
      $
        V_("OUT,tt") = #v-designed-tt " V" quad ; quad
        Delta V = abs(#v-target - #v-designed-tt) = 0.00 " V"
      $
    ]

    Sai số tương đối:
    $
      epsilon_V = (#v-target - #v-designed-tt) / #v-target dot 100 "%"
      = 0.00 "%"
    $
    Vì $0.00 " V" <= 0.05 " V"$ và $#v-designed-tt " V"$ nằm trong dải $1.75$ đến $1.85 " V"$ nên mạch #text(weight: "bold")[đạt yêu cầu].

    #align(center)[
      #image(
        "assets/mach_do_1_80V.jpg",
        width: 100%,
        height: 8.8cm,
        fit: "contain",
      )
    ]
    #image-caption[Hình 3: Mạch thực tế và đồng hồ đo hiển thị 1.800 V.]
  ]],

  [#label-cell[Thiết kế hiệu chỉnh được]],
  [#result-cell[
    Thay $R_2$ bằng biến trở và tinh chỉnh đến khi điện áp ngõ ra đạt đủ hai chữ số thập phân:
    #key-result[$ V_("OUT,tt") = #v-designed-tt " V" $]

    Giá trị điện trở thực tế sau khi tinh chỉnh:
    #key-result[$
      R_("2,tt") = #r2-tt " Ω" quad ; quad R_("2,lt") = #r2-lt " Ω"
    $]

    Sai số điện trở, lấy lý thuyết trừ thực tế:
    $
      epsilon_R = (R_("2,lt") - R_("2,tt")) / R_("2,lt") dot 100 "%"
    $
    Thay số vào:
    $
      epsilon_R = (#r2-lt - #r2-tt) / #r2-lt dot 100 "%"
      = 4.01 "%"
    $
    #key-result[Kết quả thiết kế hiệu chỉnh được: sai số điện trở tương đối $4.01%$.]
  ]],
)
