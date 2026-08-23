#include <math.h> // Dùng log() để giải phương trình beta của điện trở nhiệt NTC.

#define VREF 4.55f // Điện áp tham chiếu ADC AVCC đã đo và hiệu chuẩn thực tế.

const byte PIN_NTC = A1; // Chân A1 nhận điện áp Vt từ cầu chia áp NTC.
const uint16_t N = 100; // Lấy trung bình 100 mẫu như chương trình trên IMG_1910.

const float R1 = 10000.0f; // Điện trở cố định R1 bằng 10 kΩ.
const float R25 = 10000.0f; // Điện trở danh định của NTC tại 25 °C.
const float B25 = 3435.0f; // Hằng số beta B25 của NTC.
const float T25_K = 298.15f; // Nhiệt độ tham chiếu 25 °C đổi sang kelvin.

// Hàm đọc bỏ mẫu đầu sau khi đổi kênh và trả về mã ADC trung bình.
float adcAverage(byte pin) {
  (void)analogRead(pin);

  uint32_t sum = 0;

  for (uint16_t i = 0; i < N; i++) {
    sum += analogRead(pin);
  }

  return sum / (float)N;
}

void setup() {
  Serial.begin(115200); // Mở Serial Monitor đúng tốc độ 115200 baud.
  analogReference(DEFAULT); // Dùng AVCC làm tham chiếu cho ADC 10 bit.
}

void loop() {
  float adcNTC = adcAverage(PIN_NTC); // Đọc điện áp Vt tại A1.

  if (adcNTC <= 0.0f || adcNTC >= 1023.0f) {
    Serial.println("LOI MACH NTC");
    delay(300);
    return; // Dừng phép tính khi NTC bị hở hoặc chập mạch.
  }

  // Đổi mã ADC trung bình thành điện áp trên NTC.
  float Vt = VREF * adcNTC / 1024.0f;

  // Suy điện trở NTC từ phương trình cầu chia áp.
  float Rt = R1 * adcNTC / (1024.0f - adcNTC);

  // Giải phương trình beta để tìm nhiệt độ tuyệt đối theo kelvin.
  float TK =
      1.0f /
      (1.0f / T25_K + log(Rt / R25) / B25);

  float T = TK - 273.15f; // Đổi nhiệt độ kelvin sang độ C.

  Serial.print("Vt = ");
  Serial.print(Vt, 3);
  Serial.print(" V; Rt = ");
  Serial.print(Rt, 1);
  Serial.print(" R; T = ");
  Serial.print(T, 2);
  Serial.println(" C;");

  delay(300); // Cập nhật kết quả khoảng 3,3 lần mỗi giây.
}
