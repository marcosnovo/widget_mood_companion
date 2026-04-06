import Foundation
import HealthKit

protocol HealthKitManaging {
    func requestAuthorization() async throws
    func fetchTodaySummary() async throws -> HealthSummary
}

enum HealthKitError: LocalizedError {
    case unavailable
    case dataTypeMissing

    var errorDescription: String? {
        switch self {
        case .unavailable: return "HealthKit no está disponible en este dispositivo."
        case .dataTypeMissing: return "No se pudieron construir los tipos de datos requeridos."
        }
    }
}

final class HealthKitManager: HealthKitManaging {
    private let store = HKHealthStore()

    private var readTypes: Set<HKObjectType> {
        guard
            let steps = HKObjectType.quantityType(forIdentifier: .stepCount),
            let exercise = HKObjectType.quantityType(forIdentifier: .appleExerciseTime),
            let stand = HKObjectType.quantityType(forIdentifier: .appleStandTime),
            let sleep = HKObjectType.categoryType(forIdentifier: .sleepAnalysis)
        else {
            return []
        }
        return [steps, exercise, stand, sleep]
    }

    func requestAuthorization() async throws {
        guard HKHealthStore.isHealthDataAvailable() else {
            throw HealthKitError.unavailable
        }
        guard !readTypes.isEmpty else {
            throw HealthKitError.dataTypeMissing
        }

        try await store.requestAuthorization(toShare: [], read: readTypes)
    }

    func fetchTodaySummary() async throws -> HealthSummary {
        guard !readTypes.isEmpty else {
            throw HealthKitError.dataTypeMissing
        }

        async let steps = sumQuantity(.stepCount, unit: HKUnit.count())
        async let exercise = sumQuantity(.appleExerciseTime, unit: HKUnit.minute())
        async let stand = sumQuantity(.appleStandTime, unit: HKUnit.minute())
        async let sleep = sleepLastNightMinutes()

        return HealthSummary(
            stepsToday: Int(try await steps.rounded()),
            exerciseMinutesToday: Int(try await exercise.rounded()),
            standMinutesToday: Int(try await stand.rounded()),
            sleepMinutesLastNight: Int(try await sleep.rounded())
        )
    }

    private func sumQuantity(_ identifier: HKQuantityTypeIdentifier, unit: HKUnit) async throws -> Double {
        guard let type = HKObjectType.quantityType(forIdentifier: identifier) else {
            throw HealthKitError.dataTypeMissing
        }

        let start = Calendar.current.startOfDay(for: .now)
        let predicate = HKQuery.predicateForSamples(withStart: start, end: .now)

        return try await withCheckedThrowingContinuation { continuation in
            let query = HKStatisticsQuery(quantityType: type,
                                          quantitySamplePredicate: predicate,
                                          options: .cumulativeSum) { _, stats, error in
                if let error {
                    continuation.resume(throwing: error)
                } else {
                    let value = stats?.sumQuantity()?.doubleValue(for: unit) ?? 0
                    continuation.resume(returning: value)
                }
            }
            store.execute(query)
        }
    }

    private func sleepLastNightMinutes() async throws -> Double {
        guard let sleepType = HKObjectType.categoryType(forIdentifier: .sleepAnalysis) else {
            throw HealthKitError.dataTypeMissing
        }

        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: .now)
        let yesterday = calendar.date(byAdding: .day, value: -1, to: todayStart) ?? todayStart
        let predicate = HKQuery.predicateForSamples(withStart: yesterday, end: .now)

        return try await withCheckedThrowingContinuation { continuation in
            let query = HKSampleQuery(sampleType: sleepType,
                                      predicate: predicate,
                                      limit: HKObjectQueryNoLimit,
                                      sortDescriptors: nil) { _, results, error in
                if let error {
                    continuation.resume(throwing: error)
                    return
                }

                let samples = (results as? [HKCategorySample]) ?? []
                let asleepValues: Set<Int> = [
                    HKCategoryValueSleepAnalysis.asleepUnspecified.rawValue,
                    HKCategoryValueSleepAnalysis.asleepCore.rawValue,
                    HKCategoryValueSleepAnalysis.asleepDeep.rawValue,
                    HKCategoryValueSleepAnalysis.asleepREM.rawValue
                ]

                let totalSeconds = samples
                    .filter { asleepValues.contains($0.value) }
                    .reduce(0.0) { partial, sample in
                        partial + sample.endDate.timeIntervalSince(sample.startDate)
                    }
                continuation.resume(returning: totalSeconds / 60)
            }
            store.execute(query)
        }
    }
}
