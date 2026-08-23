#import "../../public-image.typ": public-image
#let image = public-image

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "27/05/2026"
#let time = "7g30"
#let practice-session = "1A"

#set document(
  title: "Bài 1: Đo dòng điện và điện áp DC",
  author: "Lương Hải Long, Nguyễn Trần Gia Huy",
)
#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.6cm, left: 1.75cm, right: 1.75cm),
  header: [
    #set text(size: 9pt, style: "italic")
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[#faculty]], [#align(right)[#course]],
    )
  ],
  footer: context [
    #set text(size: 9pt, style: "italic")
    #grid(
      columns: (1fr, 1fr),
      [#align(left)[Chương trình Chất Lượng Cao]],
      [#align(right)[#counter(page).display()]],
    )
  ],
)
#set text(font: "Times New Roman", size: 11.5pt, lang: "vi")
#set par(justify: true, leading: 0.78em)
#set figure.caption(separator: [: ])

#let center-bold(body) = align(center)[#text(weight: "bold")[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.74em)
  #align(center + horizon)[#text(weight: "bold", size: 10.5pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.76em)
  #body
]
#let linefill = box(width: 2.8cm)[#line(length: 100%, stroke: 0.45pt)]

#align(center)[
  #text(weight: "bold")[BÁO CÁO THỰC HÀNH]
  #v(0.18cm)
  #text(weight: "bold")[BÀI 1: ĐO DÒNG ĐIỆN VÀ ĐIỆN ÁP DC]
  #v(0.08cm)
  Giảng viên phụ trách: #teacher
]

#v(0.2cm)

#align(center)[
  Ngày: #date #h(0.7cm) Giờ: #time
]

#v(0.14cm)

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
  row-gutter: 0.08cm,
  [#text(weight: "bold")[Thành viên:]],
  [
    - #text(weight: "bold")[Họ và tên:] Lương Hải Long, #text(weight: "bold")[Mã số sinh viên:] 22207056
  ],

  [],
  [
    - #text(weight: "bold")[Họ và tên:] Nguyễn Trần Gia Huy, #text(weight: "bold")[Mã số sinh viên:] 24207118
  ],
)

#v(0.16cm)

#table(
  columns: (1.35cm, 1fr),
  stroke: 0.65pt,
  inset: (x: 5pt, y: 5pt),
  align: (center, left),
  table.cell(colspan: 2, inset: 4pt)[#center-bold[BẢNG KẾT QUẢ]],

  [#label-cell[Câu hỏi chuẩn bị]],
  [#result-cell[
    #text(weight: "bold")[1. Đo dòng điện DC không cần cắt dây tải:] Có thể dùng cảm biến dòng Hall hoặc kìm đo dòng DC. Dòng điện chạy trong dây dẫn tạo ra từ trường; cảm biến Hall đo từ trường này rồi mạch xử lý quy đổi về dòng điện. Khi đo cần kẹp quanh một dây dẫn, không kẹp đồng thời dây đi và dây về vì hai từ trường có thể triệt tiêu nhau. \
    #v(0.12cm)
    #text(weight: "bold")[2. Phương pháp đo điện thế DC ngoài vôn kế:] Có thể dùng dao động ký ở chế độ DC coupling, mạch chia áp kết hợp ADC/DAQ, phương pháp bù điện thế, đầu dò cao áp hoặc mạch khuếch đại đo lường có cách ly.
  ]],

  [#label-cell[Đặc tính đồng hồ VOM]],
  [#result-cell[
    #text(weight: "bold")[Độ nhạy của VOM:] \
    Đọc trên mặt VOM ở thang DC: $S_("DC") = 20 " kΩ/V"$. \
    #v(0.12cm)
    #text(weight: "bold")[Tổng trở vào của VOM tại giai đo 10 VDC:] \
    Hàm tính tổng trở vào theo tầm đo:
    $ R_("in")(V_("range")) = S_("DC") dot V_("range") $
    Áp dụng với $V_("old") = 10 " VDC"$:
    $ R_("in,10V") = 20 " kΩ/V" dot 10 " V" = 200 " kΩ" $
    #v(0.12cm)
    #text(weight: "bold")[Cường độ dòng điện lớn nhất của điện kế VOM:] \
    Hàm tính dòng cực đại:
    $ I_("max")(S_("DC")) = 1 / S_("DC") $
    $ I_("max") = 1 / (20 000 " Ω/V") = 50 " µA" $
  ]],

  [#label-cell[Mở rộng tầm đo điện thế DC trên VOM]],
  [#result-cell[
    #text(weight: "bold")[Giá trị điện trở Shunt để mở rộng tầm đo:] \
    Với đo điện áp, điện trở shunt theo tài liệu được mắc nối tiếp với VOM. Công thức tổng quát:
    $ R_s = V_("new") / I_("max") - R_("in,old") $
    Do $I_("max") = 1 / S_("DC")$ và $R_("in,old") = S_("DC") dot V_("old")$, công thức rút gọn:
    $ R_s = S_("DC") dot (V_("new") - V_("old")) $
    Với $V_("old") = 10 " V"$, $V_("new") = 12 " V"$:
    $ R_s = 20 " kΩ/V" dot (12 - 10) " V" = 40 " kΩ" $
    Chọn bộ điện trở thực hiện:
    $ R_s = 39 " kΩ" + 1 " kΩ" = 40 " kΩ" $

    #v(0.12cm)
    #text(weight: "bold")[Sơ đồ mạch thực hiện mở rộng giai đo điện thế DC:] \
    #align(center)[
      #image(
        "assets/photo_so_do_tay.jpg",
        height: 8.7cm,
        fit: "contain",
      )
    ]
    #align(center)[
      #text(
        size: 9.5pt,
        style: "italic",
      )[Hình 1: Sơ đồ mạch mở rộng tầm đo do nhóm vẽ.]
    ]
    #v(0.12cm)
    #align(center)[
      #image(
        "assets/photo_vom_46v.jpg",
        width: 96%,
        fit: "contain",
      )
    ]
    #align(center)[
      #text(
        size: 9.5pt,
        style: "italic",
      )[Hình 2: Mạch đo thực tế của nhóm khi kiểm tra nguồn mẫu 5 V.]
    ]

    #v(0.1cm)
    #text(weight: "bold")[Giá trị điện thế VOM mở rộng đo được:] \
    Nguồn mẫu được chỉnh trên bộ nguồn phòng thí nghiệm:
    $ V_("ref") = 5.00 " V" $
    Giá trị đọc được trên VOM sau khi mắc điện trở mở rộng:
    $ V_("VOM") = 4.60 " V" $
    Không cần đo 12 V theo yêu cầu thực hành; phép đo 5 V đủ để kiểm tra lại VOM sau khi mở rộng.

    #v(0.12cm)
    #text(weight: "bold")[Sai số giữa VOM mở rộng và thực tế (%):] \
    Theo yêu cầu: giá trị mới trừ giá trị cũ, chia cho giá trị cũ rồi nhân 100%.
    $ epsilon = (V_("VOM") - V_("ref")) / V_("ref") dot 100 "%" $
    $ epsilon = (4.60 - 5.00) / 5.00 dot 100 "%" = -8.00 "%" $
    Sai số có dấu âm vì VOM đọc thấp hơn nguồn mẫu. Khi đánh giá độ lệch:
    $ abs(epsilon) = 8.00 "%" < 10 "%" $
    Kết luận: kết quả đo đạt yêu cầu sai số cho bài thực hành.
  ]],
)
