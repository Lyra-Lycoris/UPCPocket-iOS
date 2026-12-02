import Foundation

struct CampusAccess {
    let timetable: Bool
    let classrooms: Bool

    static let build = Self(
        timetable: timetableEnabled,
        classrooms: classroomsEnabled
    )

    private static var timetableEnabled: Bool {
        #if CAMPUS_TIMETABLE_PILOT
        true
        #else
        false
        #endif
    }

    private static var classroomsEnabled: Bool {
        #if CAMPUS_CLASSROOMS_PILOT
        true
        #else
        false
        #endif
    }

    static let timetableURL = URL(string: "https://app.upc.edu.cn/site/weekschedule/index")!
    static let classroomsURL = URL(string: "https://app.upc.edu.cn/freeclass/wap/default/all")!
}
