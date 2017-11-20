export class Session
{
    constructor(readonly description : string, readonly attendances : Attendance[])
    {
        // NOP
    }
}

export class Portal
{
    constructor(readonly id : string, readonly sessionId : number, readonly birth : Date, readonly death : Date)
    {
        // NOP
    }

    isOpen() : boolean
    {
        const now = new Date().getTime();

        return this.birth.getTime() <= now && now <= this.death.getTime();
    }
}

export class Attendance
{
    constructor(readonly studentId : string, readonly fname : string, readonly lname : string, readonly ip : string)
    {
        // NOP
    }
}

export function registerAttendance(portal_id : string, student_id : string) : Promise<Response>
{
    return fetch(`/api/v1/portals/${portal_id}/${student_id}`, {
        headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json'
        },
        method: 'POST'
    });
}

export async function fetchPortals() : Promise<Portal[]>
{
    const portalsRawData = await fetch('/api/v1/portals');
    const portalsData = await portalsRawData.json();

    return portalsData.map( (portalData : any) => {
        const { portal_id, session_id, birth, death } = portalData;

        return new Portal(portal_id, session_id, birth, death);
    });
}

export async function fetchPortal(portalId : string) : Promise<Portal | null>
{
    const url = `/api/v1/portals/${portalId}`
    const portalRawData = await fetch(url);
    const portalData = await portalRawData.json();

    if ( portalData.success )
    {
        const { "session_id": sessionId, birth, death } = portalData;

        return new Portal(portalId, sessionId, new Date(birth), new Date(death));
    }
    else
    {
        return null;
    }
}

export async function fetchSession(session_id : number) : Promise<Session>
{
    const url = `/api/v1/sessions/${session_id}`;
    const sessionsRawData = await fetch(url);
    const {description, "attendances": attendancesData} = await sessionsRawData.json();

    const attendances = attendancesData.map( (attendance : any) => {
        const { "student_id": studentId, fname, lname, "ip_address": ip } = attendance;

        return new Attendance(studentId, fname, lname, ip);
    });

    return new Session(description, attendances);
}

export function isWellFormedId(studentId : string) : boolean
{
    const regex = /^r\d{7}$/;

    return regex.test(studentId);
}