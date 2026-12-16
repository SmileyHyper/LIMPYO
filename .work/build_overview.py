from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import landscape, letter
from reportlab.lib import colors
from reportlab.platypus import Paragraph
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_LEFT, TA_CENTER
from reportlab.pdfbase.pdfmetrics import stringWidth
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from pathlib import Path

FONTS = Path(__file__).parent / 'fonts'
for name, file in [
    ('Inter', 'Inter-Regular.ttf'),
    ('Inter-Bold', 'Inter-Bold.ttf'),
    ('Inter-Italic', 'Inter-Italic.ttf'),
    ('Inter-BoldItalic', 'Inter-BoldItalic.ttf'),
    ('Inter-Medium', 'Inter-Medium.ttf'),
    ('Inter-SemiBold', 'Inter-SemiBold.ttf'),
]:
    pdfmetrics.registerFont(TTFont(name, str(FONTS / file)))
pdfmetrics.registerFontFamily('Inter', normal='Inter', bold='Inter-Bold',
                              italic='Inter-Italic', boldItalic='Inter-BoldItalic')

OUT = Path('output/pdf/LIMPYO-SLSU-project-overview-updated.pdf')
OUT.parent.mkdir(parents=True, exist_ok=True)
W, H = landscape(letter)
NAVY = colors.HexColor('#0B1F44')
NAVY2 = colors.HexColor('#13366B')
BLUE = colors.HexColor('#2877BD')
GREEN = colors.HexColor('#14744A')
MINT = colors.HexColor('#E5F3EC')
GOLD = colors.HexColor('#F0C24F')
INK = colors.HexColor('#14213D')
MUTED = colors.HexColor('#5B6B83')
LINE = colors.HexColor('#DCE4EF')
PALE = colors.HexColor('#F4F7FB')
WHITE = colors.white

pdf = canvas.Canvas(str(OUT), pagesize=(W, H), pageCompression=1)
pdf.setTitle('LIMPYO SLSU - Project Overview (Updated)')
pdf.setAuthor('LIMPYO SLSU Project Team')
pdf.setSubject('System workflow, sidebar feature guide, and illustrative demo data')

styles = {
    'body': ParagraphStyle('body', fontName='Inter', fontSize=10, leading=14, textColor=INK),
    'small': ParagraphStyle('small', fontName='Inter', fontSize=8.5, leading=11, textColor=MUTED),
    'white': ParagraphStyle('white', fontName='Inter', fontSize=10, leading=14, textColor=WHITE),
    'tiny': ParagraphStyle('tiny', fontName='Inter', fontSize=7.5, leading=9.5, textColor=MUTED),
    'center': ParagraphStyle('center', fontName='Inter', fontSize=9, leading=12, textColor=MUTED, alignment=TA_CENTER),
}

def para(text, x, y_top, width, style='body', max_h=300):
    p = Paragraph(text, styles[style])
    _, h = p.wrap(width, max_h)
    p.drawOn(pdf, x, y_top - h)
    return h

def rounded(x, y, w, h, fill=WHITE, stroke=LINE, r=12, sw=0.8):
    pdf.setLineWidth(sw)
    pdf.setFillColor(fill)
    pdf.setStrokeColor(stroke)
    pdf.roundRect(x, y, w, h, r, fill=1, stroke=1)

def label(text, x, y, color=GREEN, size=8):
    pdf.setFillColor(color)
    pdf.setFont('Inter-Bold', size)
    pdf.drawString(x, y, text.upper())

def title(kicker, heading, sub=None):
    label(kicker, 42, H-48)
    pdf.setFillColor(NAVY)
    pdf.setFont('Inter-Bold', 25)
    pdf.drawString(42, H-81, heading)
    if sub:
        para(sub, 42, H-94, W-84, 'small')

def footer(n, tag='PROJECT OVERVIEW'):
    pdf.setStrokeColor(LINE); pdf.setLineWidth(.6); pdf.line(42, 29, W-42, 29)
    pdf.setFont('Inter', 7.5); pdf.setFillColor(MUTED)
    pdf.drawString(42, 16, 'LIMPYO SLSU  /  DEMONSTRATION GUIDE  /  09 DECEMBER 2026')
    pdf.drawRightString(W-42, 16, f'{tag}   {n:02d}')

def card(x, y, w, h, heading, body, accent=GREEN, fill=WHITE, head_size=12):
    rounded(x, y, w, h, fill=fill)
    pdf.setFillColor(accent); pdf.roundRect(x, y+h-5, w, 5, 2, fill=1, stroke=0)
    pdf.setFillColor(NAVY); pdf.setFont('Inter-Bold', head_size); pdf.drawString(x+15, y+h-27, heading)
    para(body, x+15, y+h-38, w-30, 'small')

def arrow(x1, y1, x2, y2, color=GREEN):
    pdf.setStrokeColor(color); pdf.setFillColor(color); pdf.setLineWidth(2)
    pdf.line(x1,y1,x2,y2)
    import math
    a=math.atan2(y2-y1,x2-x1); L=7
    p1=(x2-L*math.cos(a-.45), y2-L*math.sin(a-.45)); p2=(x2-L*math.cos(a+.45), y2-L*math.sin(a+.45))
    path=pdf.beginPath(); path.moveTo(x2,y2); path.lineTo(*p1); path.lineTo(*p2); path.close()
    pdf.drawPath(path, fill=1, stroke=0)

def section_page(kicker, heading, sub=None):
    pdf.setFillColor(PALE); pdf.rect(0,0,W,H,fill=1,stroke=0)
    title(kicker,heading,sub)

def badge(text, x, y, fill=MINT, fg=GREEN):
    tw=stringWidth(text,'Inter-Bold',8)+18
    pdf.setFillColor(fill); pdf.roundRect(x,y,tw,19,9,fill=1,stroke=0)
    pdf.setFillColor(fg); pdf.setFont('Inter-Bold',8); pdf.drawString(x+9,y+6,text)
    return tw

def table(x, y_top, widths, rows, row_h=27, header=True, font=8):
    total=sum(widths); y=y_top
    for ri,row in enumerate(rows):
        y-=row_h
        if ri==0 and header:
            pdf.setFillColor(NAVY); pdf.roundRect(x,y,total,row_h,5,fill=1,stroke=0)
        else:
            pdf.setFillColor(WHITE if ri%2 else colors.HexColor('#F8FAFD')); pdf.rect(x,y,total,row_h,fill=1,stroke=0)
            pdf.setStrokeColor(LINE); pdf.line(x,y,x+total,y)
        xx=x
        for ci,val in enumerate(row):
            pdf.setFont('Inter-Bold' if ri==0 and header else 'Inter',font)
            pdf.setFillColor(WHITE if ri==0 and header else INK)
            txt=str(val)
            while stringWidth(txt,'Inter-Bold' if ri==0 and header else 'Inter',font)>widths[ci]-10 and len(txt)>5:
                txt=txt[:-4]+'...'
            pdf.drawString(xx+6,y+row_h/2-3,txt)
            xx+=widths[ci]
    return y

# 1 - cover: custom vector illustration of campus, leaf, and signal flow
pdf.setFillColor(NAVY); pdf.rect(0,0,W,H,fill=1,stroke=0)
pdf.setFillColor(NAVY2); pdf.circle(W-55,H-25,225,fill=1,stroke=0)
pdf.setFillColor(colors.HexColor('#1C4B7F')); pdf.circle(W-80,H-15,150,fill=1,stroke=0)
pdf.setStrokeColor(GOLD); pdf.setLineWidth(3); pdf.arc(W-300,35,W+40,210,8,164)
label('SOUTHERN LEYTE STATE UNIVERSITY',46,H-58,GOLD,9)
pdf.setFillColor(WHITE); pdf.setFont('Inter-Bold',34); pdf.drawString(46,H-112,'LIMPYO SLSU')
pdf.setFont('Inter-Bold',22); pdf.drawString(46,H-147,'Project overview')
para('A practical guide to monitoring campus activities, estimating single-use plastic, and turning records into useful reports.',46,H-166,390,'white')
# vector campus building
bx,by=W-320,95
pdf.setFillColor(colors.HexColor('#F2F6FB')); pdf.roundRect(bx,by,260,128,8,fill=1,stroke=0)
pdf.setFillColor(colors.HexColor('#D8E4F1')); pdf.rect(bx+14,by+18,232,64,fill=1,stroke=0)
pdf.setFillColor(colors.HexColor('#AFC8DD')); pdf.rect(bx+34,by+30,41,43,fill=1,stroke=0); pdf.rect(bx+91,by+30,41,43,fill=1,stroke=0); pdf.rect(bx+148,by+30,41,43,fill=1,stroke=0); pdf.rect(bx+205,by+30,27,43,fill=1,stroke=0)
pdf.setFillColor(NAVY2); pdf.rect(bx+112,by,39,68,fill=1,stroke=0)
pdf.setFillColor(GOLD); pdf.rect(bx+5,by+82,250,8,fill=1,stroke=0)
# tree/leaf motifs
for tx,ty in [(bx-36,by+42),(bx+280,by+36),(bx-10,by+162)]:
    pdf.setStrokeColor(colors.HexColor('#8ED0AA'));pdf.setLineWidth(2);pdf.line(tx,ty-22,tx,ty+18)
    pdf.setFillColor(colors.HexColor('#2C9B68'));pdf.ellipse(tx-13,ty+1,tx+1,ty+18,fill=1,stroke=0);pdf.ellipse(tx,ty+8,tx+16,ty+22,fill=1,stroke=0)
rounded(46,75,292,106,fill=colors.HexColor('#112A55'),stroke=colors.HexColor('#36547D'))
pdf.setFillColor(GOLD);pdf.roundRect(46,177,292,4,2,fill=1,stroke=0)
pdf.setFillColor(WHITE);pdf.setFont('Inter-Bold',12);pdf.drawString(61,155,'What this guide covers')
para('The end-to-end data flow, every sidebar feature, practical staff workflows, and a clearly labeled six-campus demo dataset.',61,145,260,'white')
label('UPDATED  /  09 DECEMBER 2026',46,42,GOLD,8)

# PWA install badge
pwa_x = 46
pwa_y = 25
pwa_w = 140
pwa_h = 40
pdf.setFillColor(WHITE); pdf.roundRect(pwa_x, pwa_y, pwa_w, pwa_h, 6, fill=1, stroke=0)
pdf.setFillColor(GOLD); pdf.setFont('Inter-Bold', 14); pdf.drawString(pwa_x+15, pwa_y+12, 'Download PWA')
pdf.setFillColor(NAVY); pdf.setFont('Inter', 9); pdf.drawString(pwa_x+15, pwa_y+25, 'Install as Progressive Web App')

pdf.showPage()

# 2 - flow diagram
section_page('01  /  SYSTEM FLOW','From campus activity to decisions','Records begin with an event. Completed events feed estimated item and weight totals; reports and analytics reuse the same underlying records.')
flow=[(42,390,144,90,'1  PLAN','Staff create an activity, choose a campus/date, record women and men counts, and select the plastic types used.'),
      (211,390,144,90,'2  ESTIMATE','For each selected item: participants x items per participant = item estimate; items x grams per item = estimated weight.'),
      (380,390,144,90,'3  COMPLETE','When status is Completed, the activity estimate is included in roll-ups. The rate used is kept with the completed estimate.'),
      (549,390,201,90,'4  REVIEW','Dashboard, Tracking, Environmental Impact, GAD Analytics, Campus Performance, and Reports summarize these records.')]
for x,y,w,h,head,body in flow: card(x,y,w,h,head,body,accent=BLUE if head.startswith('2') else GREEN)
for x1,x2 in [(187,207),(356,376),(525,545)]: arrow(x1,435,x2,435)
# data stores
card(72,215,278,105,'Activity record','Campus, date, event status, participant totals, women/men counts, chosen item types, and any adjusted quantities.',accent=GOLD)
card(442,215,278,105,'Estimate settings','Sixteen item types each have a grams-per-item value and items-per-participant value. Values are starting assumptions and can be edited.',accent=GOLD)
arrow(211,325,274,386); arrow(581,325,279,386,color=BLUE)
rounded(108,92,576,70,fill=colors.HexColor('#EEF6F1'),stroke=colors.HexColor('#CFE8D9'))
label('Traceability rule',126,139,GREEN,8)
para('Estimated rows stay linked to their activity and item type. Activities without a complete women/men split are omitted from the sex-based weight allocation.',126,130,540,'small')
footer(2); pdf.showPage()

# 3 - all navigation
section_page('02  /  NAVIGATION','Every sidebar feature','The sidebar groups the system into monitoring, analytics, and administration tasks. The cards below describe each destination in plain language.')
features=[
('Dashboard','University-wide snapshot: activities, participation, estimated items and weight, and environmental progress.'),
('Activity Monitoring','Create, find, edit, complete, and review activity records; view event-level plastic quantities and estimates.'),
('Single-Use Item Tracking','Review estimated plastic items and weight by item, campus, activity, and date; edit the 16 estimate rates.'),
('Policy Compliance','Review campus assessment rates, findings, and current status; record new assessments.'),
('Environmental Impact','Summarize estimated plastic weight and items avoided from completed activity records.'),
('GAD Analytics','Explore sex-disaggregated participation by campus, date, and activity; see estimated weight shares.'),
('Reports','Choose a report type, scope, and period; preview monitoring and impact information and export.'),
('Campus Performance','Compare the six campuses across activity, participation, items, weight, and compliance.'),
('GAD Import','Validate CSV participation data before confirming an import. Available to authorized import users.'),
('Settings','Update the signed-in user profile, university email, and password.')]
positions=[]
for i,(head,body) in enumerate(features):
    col=i%2; row=i//2; x=42+col*360; y=H-145-row*83
    card(x,y-62,340,70,head,body,accent=GREEN if i<5 else BLUE,head_size=10)
footer(3); pdf.showPage()

# 4 - activity record
section_page('03  /  MONITORING','Activity Monitoring is the source of event data','The event form keeps participation and plastic estimates together, so staff can trace an item total back to the activity that produced it.')
card(42,375,338,130,'Create or update an activity','Required: activity name, campus, date, and status. Record women and men as whole numbers when known. The total is derived from those counts. Add notes and choose which of the 16 single-use plastic types were used.',accent=GREEN)
card(412,375,338,130,'Event-level plastic estimate','Ticked item types get a suggested count from total participants x items per participant. Staff can change a quantity for a known event-specific count. The form previews estimated grams and kilograms before saving.',accent=BLUE)
label('WORKING THE ACTIVITY LIST',42,342)
table(42,328,[135,145,138,150,140], [['LIST CONTROL','WHAT STAFF CAN DO','STATUS','PLASTIC SUMMARY','ROW ACTION'],['Search and filters','Find event or campus','Scheduled / In review / Completed','Items and kg estimate','View / Edit / Delete'],['Status tabs','Narrow the list','Only Completed feeds roll-ups','Per event and item type','Export list']],row_h=32,font=7.5)
rounded(42,102,708,103,fill=WHITE)
label('ILLUSTRATIVE EVENT PREVIEW  /  DEMO DATA',58,184,GOLD,8)
pdf.setFillColor(NAVY);pdf.setFont('Inter-Bold',13);pdf.drawString(58,159,'Orientation  /  Main Campus  /  09 Dec 2026')
pdf.setFillColor(MUTED);pdf.setFont('Inter',9);pdf.drawString(58,140,'50 participants  |  30 women  |  20 men  |  Plastic cups: 350 items  |  Estimated weight: 2.87 kg')
para('Demo calculation: 50 participants x 7 cups per participant = 350 cups; 350 x 8.2 g per cup = 2,870 g (2.87 kg). All rates and activity rows in this walkthrough are illustrative.',58,126,670,'small')
footer(4);pdf.showPage()

# 5 tracking page
section_page('04  /  ESTIMATES','Single-Use Item Tracking','This page rolls up activity-level item estimates. Completed activities contribute; future and in-review activities remain outside the impact totals.')
card(42,388,214,100,'16 plastic types','Bottles, cups, straws, stirrers, wrappers, sachets, lids, containers, plates, utensils, bags, and cling wraps.',accent=GREEN)
card(268,388,214,100,'Activity trace','Each estimate is tied to an activity, campus, date, and plastic item so a summary can be followed back to its event.',accent=BLUE)
card(494,388,256,100,'Plastic Weight Setting','Each item has a grams-per-item rate and items-per-participant rate used for the suggested estimate.',accent=GOLD)
label('ESTIMATE FORMULA',42,354)
rounded(42,270,708,66,fill=NAVY,stroke=NAVY)
pdf.setFillColor(WHITE);pdf.setFont('Inter-Bold',16);pdf.drawCentredString(W/2,311,'Participant count  x  item rate  =  estimated items')
pdf.setFillColor(GOLD);pdf.setFont('Inter-Bold',13);pdf.drawCentredString(W/2,287,'Estimated items  x  grams per item  =  estimated plastic weight')
label('SAMPLE RATE  /  DEMO ONLY',42,237,GREEN)
table(42,222,[198,180,150,180], [['PLASTIC TYPE','ITEMS / PARTICIPANT','GRAMS / ITEM','50-PERSON EVENT'],['Plastic cups','7','8.2 g','350 items / 2.87 kg'],['Water bottles','1','12.0 g','50 items / 0.60 kg'],['Plastic straws','2','0.5 g','100 items / 0.05 kg']],row_h=30,font=8)
para('The numbers above are sample assumptions for this overview, not measured material weights. Actual estimates depend on the settings and item choices saved in the application.',42,78,700,'tiny')
footer(5);pdf.showPage()

# 6 dashboard environment
section_page('05  /  OVERVIEW','Dashboard and Environmental Impact','Use the dashboard for a quick university-wide read, then open Environmental Impact to focus on estimated plastic reduction over time.')
# metric tiles
metrics=[('150','activities'),('12,500','participants'),('7,500 / 5,000','women / men'),('85,000','items avoided'),('620 kg','estimated weight'),('96%','compliance')]
for i,(val,cap) in enumerate(metrics):
    x=42+(i%3)*237; y=425-(i//3)*86
    rounded(x,y,218,68,fill=NAVY if i==0 else WHITE,stroke=NAVY if i==0 else LINE)
    pdf.setFillColor(WHITE if i==0 else NAVY);pdf.setFont('Inter-Bold',17);pdf.drawString(x+14,y+39,val)
    pdf.setFillColor(colors.HexColor('#C7D4E9') if i==0 else MUTED);pdf.setFont('Inter',8.5);pdf.drawString(x+14,y+18,cap.upper())
card(42,125,336,115,'Dashboard panels','Headline cards, Participation by sex, item totals by category, compliance by campus, and shortcuts to view/add activities.',accent=GREEN)
card(396,125,354,115,'Environmental Impact','Completed activity estimates feed weight and item totals; review trends by month and compare against a baseline.',accent=BLUE)
# mini bar chart
vals=[34,42,48,57,54,62,69,74]
for i,v in enumerate(vals):
    x=436+i*34; h=v*.65
    pdf.setFillColor([GREEN,BLUE][i%2]);pdf.roundRect(x,140,18,h,4,fill=1,stroke=0)
    pdf.setFillColor(MUTED);pdf.setFont('Inter',6.5);pdf.drawCentredString(x+9,130,['J','F','M','A','M','J','J','A'][i],)
para('Illustrative dashboard values and trend; use the application for current figures.',42,108,708,'tiny')
footer(6);pdf.showPage()

# 7 Compliance and GAD
section_page('06  /  PEOPLE & POLICY','Policy Compliance and GAD Analytics','Two complementary views: whether campuses meet policy expectations, and who participates in the programs being monitored.')
card(42,375,338,129,'Policy Compliance','Compare assessment rates for all six campuses, review open findings, and track the status note for each assessment. The dashboard and compliance report provide a compact summary.',accent=GREEN)
card(412,375,338,129,'GAD Analytics','Filter participation by campus and date. Compare women and men totals by campus and activity. The page includes a sex-distribution donut and campus comparison bars.',accent=BLUE)
rounded(42,161,338,172,fill=WHITE)
label('DEMO  /  COMPLIANCE',58,310,GREEN)
camp_rates=[('Main Campus',98),('Tomas Oppus',96),('Bontoc',95),('San Juan',94),('Hinunangan',97),('Maasin City',96)]
for i,(n,v) in enumerate(camp_rates):
    y=284-i*22
    pdf.setFillColor(INK);pdf.setFont('Inter',8);pdf.drawString(58,y,n)
    pdf.setFillColor(colors.HexColor('#E7EDF4'));pdf.roundRect(165,y-2,150,8,4,fill=1,stroke=0)
    pdf.setFillColor(GREEN);pdf.roundRect(165,y-2,150*v/100,8,4,fill=1,stroke=0)
    pdf.setFillColor(NAVY);pdf.setFont('Inter-Bold',8);pdf.drawRightString(358,y,f'{v}%')
rounded(412,161,338,172,fill=WHITE)
label('DEMO  /  PARTICIPATION SPLIT',428,310,BLUE)
pdf.setFillColor(colors.HexColor('#7046AD'));pdf.setFillColor(colors.HexColor('#7046AD'));pdf.wedge(448,194,548,294,90,216,fill=1,stroke=0)
pdf.setFillColor(BLUE);pdf.wedge(448,194,548,294,306,144,fill=1,stroke=0)
pdf.setFillColor(WHITE);pdf.circle(498,244,29,fill=1,stroke=0)
pdf.setFillColor(NAVY);pdf.setFont('Inter-Bold',10);pdf.drawCentredString(498,247,'12,500')
pdf.setFillColor(MUTED);pdf.setFont('Inter',6.5);pdf.drawCentredString(498,236,'participants')
pdf.setFillColor(INK);pdf.setFont('Inter-Bold',9);pdf.drawString(565,265,'Women  7,500  (60%)')
pdf.drawString(565,242,'Men     5,000  (40%)')
para('For estimated plastic weight shares, completed activities are allocated by recorded women/men participant counts; records without a sex split are skipped.',565,224,168,'tiny')
footer(7);pdf.showPage()

# 8 reports and campus
section_page('07  /  COMPARISON & OUTPUTS','Campus Performance and Reports','Compare a campus or reporting period, then export the view staff need for planning, review, and communication.')
label('SIX-CAMPUS DEMONSTRATION DATA  /  ILLUSTRATIVE',42,413,GREEN)
campus_rows=[
['CAMPUS','ACTIVITIES','PARTICIPANTS','ITEMS AVOIDED','EST. WEIGHT','COMPLIANCE'],
['Main Campus','48','4,500','28,000','205 kg','98%'],
['Tomas Oppus','30','2,200','15,000','110 kg','96%'],
['Bontoc','20','1,400','9,000','65 kg','95%'],
['San Juan','18','1,200','7,500','54 kg','94%'],
['Hinunangan','16','1,300','8,500','62 kg','97%'],
['Maasin City','18','1,900','17,000','124 kg','96%'],
['DEMO TOTAL','150','12,500','85,000','620 kg','96%']]
table(42,398,[139,88,104,120,100,105],campus_rows,row_h=31,font=8)
card(42,47,338,92,'Campus Performance','Rank or compare campus measures. The demo table totals match the headline demo figures used in this overview.',accent=GREEN)
card(412,47,338,92,'Reports','Select activities, items avoided, policy compliance, environmental impact, or GAD participation; set dates and campus; review and download.',accent=BLUE)
footer(8);pdf.showPage()

# 9 admin tasks
section_page('08  /  ADMINISTRATION','GAD Import and Settings','Import and profile tools support accurate records and secure day-to-day use.')
card(42,362,338,142,'GAD Import','Upload a CSV or Excel file, validate its rows, review errors by row, and confirm the import. A template guides staff on the required activity, campus, date, women, and men fields. The route is restricted to authorized import users.',accent=BLUE)
card(412,362,338,142,'Settings / profile','The signed-in user can update their name and university email or change their password after entering the current password. University email validation follows the SLSU sign-up rule.',accent=GREEN)
label('IMPORT CHECKLIST',42,326,GREEN)
steps=[('01','Prepare','Use the template and fill one activity per row.'),('02','Preview','Resolve row-level errors before confirming.'),('03','Confirm','Save valid participation records.'),('04','Review','Open GAD Analytics and filter to the imported period.')]
for i,(num,head,body) in enumerate(steps):
    x=42+i*177
    rounded(x,211,161,91,fill=WHITE)
    badge(num,x+12,274,fill=MINT)
    pdf.setFillColor(NAVY);pdf.setFont('Inter-Bold',10);pdf.drawString(x+12,254,head)
    para(body,x+12,244,135,'tiny')
    if i<3: arrow(x+164,254,x+175,254)
rounded(42,105,708,68,fill=colors.HexColor('#FFF7DD'),stroke=colors.HexColor('#F2D98A'))
label('ACCESS NOTE',58,151,colors.HexColor('#8A6200'))
para('Project overview only: current navigation and application routes define the behaviors summarized here. Import is permission-gated; Settings refers to the logged-in user profile. Sample figures elsewhere in this guide are demonstration values, not a claim about live database totals.',58,140,675,'small')
footer(9);pdf.showPage()

# 10 demo ledger and formula
section_page('09  /  DEMO DATA','A small example, end to end','These two example records show how an activity estimate becomes a plastic summary and a sex-based weight share. All rates below are demo assumptions.')
rows=[
['ACTIVITY','CAMPUS','WOMEN / MEN','PLASTIC ITEM','ITEMS','EST. WEIGHT'],
['Orientation','Main Campus','30 / 20','Plastic cups','350','2.87 kg'],
['Seminar','Tomas Oppus','50 / 25','Plastic cups','525','4.31 kg'],
['Example subtotal','2 campuses','80 / 45','Plastic cups','875','7.18 kg']]
table(42,426,[131,108,105,136,78,98],rows,row_h=34,font=8)
card(42,155,340,105,'Women share','Orientation: 2.87 kg x 30 / 50 = 1.72 kg. Seminar: 4.31 kg x 50 / 75 = 2.87 kg. Total demo women share: 4.59 kg.',accent=colors.HexColor('#7046AD'))
card(408,155,342,105,'Men share','Orientation: 2.87 kg x 20 / 50 = 1.15 kg. Seminar: 4.31 kg x 25 / 75 = 1.44 kg. Total demo men share: 2.58 kg.',accent=BLUE)
rounded(42,58,708,75,fill=WHITE)
label('HOW TO READ THE DEMO',58,116,GREEN)
para('Orientation: 50 x 7 cups/person = 350 cups; 350 x 8.2 g = 2,870 g (2.87 kg). Seminar: 75 x 7 = 525 cups; 525 x 8.2 g = 4,305 g (4.31 kg). Shares are allocated by participant count; displayed totals are rounded.',58,104,670,'tiny')
footer(10);pdf.showPage()

# 11 definitions and provenance
section_page('10  /  READING THE NUMBERS','Definitions and scope','Use these notes when reviewing a dashboard, export, or printed summary.')
defs=[
('Activity','A program or event registered with a campus, date, participant counts, status, and any selected plastic types.'),
('Completed activity','An activity whose status is Completed. Only completed activities feed the automatic plastic estimate roll-up.'),
('Estimated items','Participant count multiplied by the item-specific items-per-participant rate, unless staff adjust the event quantity.'),
('Estimated weight','Estimated item count multiplied by the stored grams-per-item rate. This is an estimate, not a scale measurement.'),
('Sex-based estimate','For a completed activity with both women and men counts, allocate its weight in proportion to those counts. Skip missing splits.'),
('Demo dataset','Numbers and rates in this guide are illustrative and are provided to show how pages connect. They are not live system totals.')]
for i,(head,body) in enumerate(defs):
    col=i%2; row=i//2; x=42+col*360; y=H-163-row*107
    card(x,y-74,340,84,head,body,accent=GOLD if i==5 else GREEN)
rounded(42,77,708,73,fill=NAVY,stroke=NAVY)
label('SYSTEM COVERAGE',58,128,GOLD)
para('Six SLSU campuses  /  16 plastic item types  /  10 sidebar destinations  /  estimated item and weight roll-ups  /  activity-linked records',58,116,674,'white')
footer(11);pdf.showPage()

pdf.save()
print(OUT.resolve())
