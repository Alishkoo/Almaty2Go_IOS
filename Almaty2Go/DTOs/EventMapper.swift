//
//  EventMapper.swift
//  Almaty2Go
//
//  Created by Alibek Baisholanov on 19.02.2026.
//


import Foundation

// MARK: - EventMapper

enum EventMapper {

    // ConcertDTO → Event
    static func toEvent(_ dto: ConcertDTO) -> Event {
        Event(
            title: dto.title,
            location: [dto.place, dto.hall].compactMap { $0 }.joined(separator: ", "),
            date: dto.date ?? "",
            imageURL: dto.poster ?? "",
            priceFrom: Int(dto.price ?? 0),
            joinedCount: "",
            isPopular: true,
            isFavorite: false
        )
    }

    // StandupDTO → CompactEvent
    static func toCompactEvent(_ dto: StandupDTO) -> CompactEvent {
        let (date, time) = parseDateTime(dto.event_dates)

        return CompactEvent(
            title: dto.title,
            description: dto.description ?? dto.card_info ?? "",
            imageURL: dto.image_mobile ?? dto.image ?? "",
            date: date,
            time: time,
            venue: dto.address ?? dto.city ?? "",
            price: dto.price ?? 0,
            ageRestriction: nil
        )
    }

    // TheatreDTO → CompactEvent
    static func toCompactEvent(_ dto: TheatreDTO) -> CompactEvent {
        let (date, time) = parseDateTime(dto.next_session_date)

        return CompactEvent(
            title: dto.name,
            description: dto.partner_name ?? "",
            imageURL: dto.small_poster ?? "",
            date: date,
            time: time,
            venue: "",
            price: dto.price_from ?? 0,
            ageRestriction: dto.age_restriction.map { "\($0)+" }
        )
    }
}

// MARK: - Helpers

private extension EventMapper {

    static func parseDateTime(_ raw: String?) -> (date: String, time: String) {
        guard let raw else { return ("", "") }

        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        let date = formatter.date(from: raw) ?? {
            formatter.formatOptions = [.withInternetDateTime]
            return formatter.date(from: raw)
        }()

        guard let date else { return (raw, "") }

        let dateFmt = DateFormatter()
        dateFmt.dateFormat = "EEE, MMM d"
        dateFmt.locale = Locale(identifier: "en_US")

        let timeFmt = DateFormatter()
        timeFmt.dateFormat = "HH:mm"

        return (dateFmt.string(from: date), timeFmt.string(from: date))
    }
}
