Use master 
create database EventDb
use EventDb
Create table UserInfo(
EmailId     varchar(50)   Primary key ,
UserName    varchar(50)   not null  Check(len(UserName) between 1 and 50) ,
Role        varchar(20)   not null  Check(Role in ('Admin','Participant')) ,
Password    varchar(20)   not null  Check(len(Password) between 6 and 20)
)

Create table EventDetails(
EventId        int           Primary key ,
EventName      varchar(50)   not null  Check(len(EventName) between 1 and 50) ,
EventCategory  varchar(50)   not null  Check(len(EventCategory) between 1 and 50) ,
EventDate      datetime      not null ,
Description    varchar(100)  null ,
Status         varchar(20)   Check(Status in ('Active','In-Active'))
)

Create table SpeakersDetails(
SpeakerId    int           Primary key ,
SpeakerName  varchar(50)   not null  Check(len(SpeakerName) between 1 and 50)
)

Create table SessionInfo(
SessionId     int           Primary key ,
EventId       int           not null ,
SessionTitle  varchar(50)   not null  Check(len(SessionTitle) between 1 and 50) ,
SpeakerId     int           not null ,
Description   varchar(100)  null ,
SessionStart  datetime      not null ,
SessionEnd    datetime      not null ,
SessionUrl    varchar(200)  null ,
Foreign key(EventId)   references EventDetails(EventId)     on delete cascade ,
Foreign key(SpeakerId) references SpeakersDetails(SpeakerId) on delete cascade ,
Check(SessionEnd > SessionStart)
)
Create table ParticipantEventDetails(
Id                  int          Primary key ,
ParticipantEmailId  varchar(50)  not null ,
EventId             int          not null ,
SessionId           int          not null ,
IsAttended          bit          Check(IsAttended in (0,1)) ,

Foreign key(ParticipantEmailId) references UserInfo(EmailId)       on delete cascade ,
Foreign key(EventId)            references EventDetails(EventId)   on delete no action ,
Foreign key(SessionId)          references SessionInfo(SessionId)  on delete no action
)