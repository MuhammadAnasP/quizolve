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