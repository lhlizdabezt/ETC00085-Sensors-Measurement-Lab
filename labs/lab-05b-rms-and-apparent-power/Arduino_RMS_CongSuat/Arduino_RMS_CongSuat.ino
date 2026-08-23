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
