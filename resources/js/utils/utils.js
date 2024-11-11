export function getQuizTypes(type = '') {
    const quizTypes = {
        'guess_and_type': 'Guess and type',
        'items_pick': 'Items pick',
        'multiple_options': 'Multiple options'
    };

    if (type && quizTypes[type]) {
        return quizTypes[type];
    }

    return quizTypes;
}

export function getYears(from = '', to = '') {
    const currentYear = new Date().getFullYear();

    if (!from) {
        from = currentYear - 80;
    }
    if (!to) {
        to = currentYear - 5;
    }

    const years = {};
    for (let i = from; i <= to; i++) {
        years[i] = i;
    }

    return years;
}

export function getTimes() {
    const times = {
        '5': '00:05',
        '10': '00:10',
        '15': '00:15',
        '30': '00:30',
        '45': '00:45',
        '60': '01:00',
        '90': '01:30',
        '120': '02:00',
        '150': '02:30',
    };

    for (let i = 3; i <= 30; i++) {
        const minutes = i * 60;
        times[minutes] = String(i).padStart(2, '0') + ':00';
    }

    return times;
}

export function getGrade(grade) {
    const grades = {
        1: 'Newbie',
        2: 'Beginner',
        3: 'Explorer',
        4: 'Frequent',
        5: 'Regular',
        6: 'Enthusiast',
        7: 'Participant',
        8: 'Veteran',
        9: 'Ambassador',
        10: 'Elite'
    };

    return grades[grade] || 'Unknown';
}

export function getTimeElapsedString(datetime, full = false) {
    const now = new Date();
    const ago = new Date(datetime);
    const diffInSeconds = Math.floor((now - ago) / 1000);

    const timeUnits = [
        { label: 'year', seconds: 60 * 60 * 24 * 365 },
        { label: 'month', seconds: 60 * 60 * 24 * 30 },
        { label: 'day', seconds: 60 * 60 * 24 },
        { label: 'hour', seconds: 60 * 60 },
        { label: 'minute', seconds: 60 },
        { label: 'second', seconds: 1 }
    ];

    for (const unit of timeUnits) {
        const value = Math.floor(diffInSeconds / unit.seconds);
        if (value > 0) {
            return `${value} ${unit.label}${value > 1 ? 's' : ''} ago`;
        }
    }

    return 'just now';
}