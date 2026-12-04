/// Nguồn dữ liệu xe. Tách khỏi enum của plugin để domain không phụ thuộc plugin.
enum VehicleSourceType { simulator, ble }

/// Kịch bản lái của simulator.
enum DrivingScenario { city, highway, incident }
