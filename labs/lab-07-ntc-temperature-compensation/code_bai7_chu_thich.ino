#include <math.h> // Dùng log() cho phương trình B của NTC và fabsf() lấy độ lớn dòng điện.

#define VREF 4.55f // Điện áp tham chiếu ADC đã hiệu chuẩn theo nguồn thực tế.

const float VQ = 2.3f; // Điện áp tĩnh của ACS712 khi dòng điện bằng 0 A.
const byte PIN_ACS = A0; // A0 nhận điện áp ngõ ra của cảm biến ACS712-05B.
const byte PIN_NTC = A1; // A1 nhận điện áp giữa hai đầu điện trở nhiệt NTC.
const uint16_t N = 500; // Lấy trung bình 500 mẫu để giảm nhiễu lượng tử ADC.

const float R1 = 10000.0f; // Điện trở cố định của cầu chia áp, đơn vị ohm.
const float R25 = 10000.0f; // Điện trở danh định của NTC tại 25 độ C.
const float B25 = 3435.0f; // Hằng số vật liệu B25 của NTC.
const float T25_K = 298.15f; // Nhiệt độ tham chiếu 25 độ C đổi sang kelvin.

// Đọc bỏ một mẫu sau khi chuyển kênh rồi lấy trung bình N mẫu ADC.
float adcAverage(byte pin) {
  (void)analogRead(pin);

  uint32_t sum = 0;

  for (uint16_t i = 0; i < N; i++) {
    sum += analogRead(pin);
  }

  return sum / (float)N;
}

// Nội suy tuyến tính độ nhạy ACS712 theo ba đoạn của đồ thị giáo trình.
bool sensitivity(float TC, float &S) {
  if (TC < -25.0f || TC > 150.0f) {
    return false; // Không ngoại suy ngoài miền nhiệt độ thí nghiệm.
  }

  if (TC < 25.0f) {
    S = 0.0523077f * TC + 183.7923f;
    return true;
  }

  if (TC < 85.0f) {
    S = 0.0150000f * TC + 184.7250f;
    return true;
  }

  S = -0.0200000f * TC + 187.7000f;
  return true;
}

void setup() {
  Serial.begin(115200); // Mở Serial Monitor đúng tốc độ 115200 baud.
  analogReference(DEFAULT); // Dùng nguồn AVCC làm điện áp tham chiếu ADC.
}

void loop() {
  float adcNTC = adcAverage(PIN_NTC); // Đọc điện áp cầu chia NTC tại A1.

  if (adcNTC <= 0.0f || adcNTC >= 1023.0f) {
    Serial.println("LOI MACH NTC");
    delay(300);
    return; // Tránh chia cho 0 khi NTC bị hở hoặc chập mạch.
  }

  // Đổi mã ADC sang điện áp Vt và suy ra điện trở Rt của NTC.
  float Vt = VREF * adcNTC / 1024.0f;
  float Rt = R1 * adcNTC / (1024.0f - adcNTC);

  // Giải phương trình B để tìm nhiệt độ tuyệt đối của NTC.
  float TK =
      1.0f /
      (1.0f / T25_K + log(Rt / R25) / B25);

  float T = TK - 273.15f; // Đổi kelvin sang độ C.
  float S = 0.0f;

  if (!sensitivity(T, S)) {
    Serial.println("LOI: T NGOAI MIEN -25..150 C");
    delay(300);
    return;
  }

  float adcACS = adcAverage(PIN_ACS); // Đọc điện áp Hall tại A0.
  float Vh = VREF * adcACS / 1024.0f;

  // S có đơn vị mV/A nên phải chia 1000 trước khi tính dòng điện.
  float Isigned = (Vh - VQ) / (S / 1000.0f);
  float I = fabsf(Isigned); // Báo độ lớn dòng tải, không phụ thuộc chiều mắc cảm biến.

  Serial.print("Vt = ");
  Serial.print(Vt, 3);
  Serial.print(" V; Rt = ");
  Serial.print(Rt, 1);
  Serial.print(" R; T = ");
  Serial.print(T, 2);
  Serial.println(" C;");

  Serial.print("Vh = ");
  Serial.print(Vh, 4);
  Serial.print(" V; S = ");
  Serial.print(S, 3);
  Serial.print(" mV/A; I = ");
  Serial.print(I, 3);
  Serial.println(" A;");

  delay(300); // Cập nhật kết quả khoảng 3,3 lần mỗi giây.
}
