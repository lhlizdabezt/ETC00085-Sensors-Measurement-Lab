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
