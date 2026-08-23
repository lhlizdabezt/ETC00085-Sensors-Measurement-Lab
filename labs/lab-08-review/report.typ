#import "../../public-image.typ": public-image
#let image = public-image

#let faculty = "Khoa Điện Tử Viễn Thông"
#let course = "Thực hành Cảm biến và Thiết bị Đo"
#let class-name = "24DTV_DK1A"
#let group-no = "01"
#let teacher = "ThS. Lê Trung Khanh"
#let date = "05/08/2026"
#let time = "7g30"
#let practice-session = "1A"

#set document(
  title: "Bài 8: Ôn tập",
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
#set figure.caption(separator: [: ])

#let center-bold(body) = align(center)[#text(weight: "bold", size: 14pt)[#body]]
#let label-cell(body) = [
  #set par(justify: false, leading: 0.72em)
  #align(center + horizon)[#text(weight: "bold", size: 12pt)[#body]]
]
#let result-cell(body) = [
  #set par(justify: true, leading: 0.8em)
  #body
]
#let blank(width: 4.6cm) = box(width: width)[#line(
  length: 100%,
  stroke: 0.45pt,
)]
#let codebox(body) = block(
  width: 100%,
  inset: 5pt,
  stroke: 0.45pt + luma(170),
  radius: 2pt,
  fill: luma(247),
)[#set text(font: "Consolas", size: 8.4pt); #body]

#align(center)[
  #text(weight: "bold", size: 16pt)[BÁO CÁO THỰC HÀNH]
  #v(0.14cm)
  #text(weight: "bold", size: 16pt)[BÀI 8: ÔN TẬP]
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

  [#label-cell[Tổng kết nội dung]],
  [#result-cell[
    #text(weight: "bold")[Các nhóm kiến thức đã thực hành:] \
    - Đo điện áp và dòng điện DC bằng VOM, mở rộng tầm đo và đánh giá sai số. \
    - Thiết kế nguồn tuyến tính dùng LM317 theo phương trình thuận, phương trình ngược và biến trở hiệu chỉnh. \
    - Đo ánh sáng bằng quang trở và transistor quang, chuyển tín hiệu cảm biến thành điện áp đọc bằng ADC. \
    - Đo dòng AC bằng biến dòng, tính RMS và công suất biểu kiến. \
    - Đo dòng bằng hiệu ứng Hall ACS712, xác định điện thế cân bằng và độ nhạy. \
    - Đo nhiệt độ bằng NTC và hiệu chỉnh sai số cảm biến theo nhiệt độ môi trường.
  ]],
  [#label-cell[Công thức cần nhớ]],
  [#result-cell[
    #text(weight: "bold")[Các công thức chính:] \
    $ R_("in") = S_("DC") dot V_("range") $
    $ I_("max") = 1 / S_("DC") $
    $ V_("LM317") = 1.25 dot (1 + R_2 / R_1) + I_("ADJ") dot R_2 $
    $ R_("LDR") = R_1 dot V_("out") / (V_("CC") - V_("out")) $
    $ I_("Hall") = (V_("out") - V_q) / S $
    $ V_("RMS") = V_("pp") / (2 sqrt(2)) $
    $ T = 1 / (1 / T_25 + ln(R_T / R_25) / B) $
  ]],
  [#label-cell[Nhận xét]],
  [#result-cell[
    #text(weight: "bold")[Nhận xét sau học phần:] \
    Các bài thực hành cho thấy đo lường không chỉ là đọc giá trị trên thiết bị, mà cần hiểu mô hình cảm biến, mạch chuyển đổi tín hiệu, giới hạn của dụng cụ đo và nguồn sai số. Khi làm báo cáo, cần ghi rõ điều kiện đo, công thức tính, số đo thực tế và kết luận sai số để kết quả có thể kiểm tra lại.

    #v(0.10cm)
    #text(weight: "bold")[Các nội dung cần điền thêm sau buổi ôn tập:] \
    #blank(width: 9.2cm) \
    #v(0.20cm)
    #blank(width: 9.2cm) \
    #v(0.20cm)
    #blank(width: 9.2cm)
  ]],
)
