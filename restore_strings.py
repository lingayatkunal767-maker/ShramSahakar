import os
import re
import glob

# 1. Gather all python files
py_files = glob.glob(r"c:\SIH-App\*.py") + glob.glob(r"C:\Users\Kunal\.gemini\antigravity-ide\brain\9b887ad6-68f9-4bc1-a4b5-f64e6451ef89\scratch\*.py")

# 2. Build mapping of var_name -> english_string
var_map = {}

patterns = [
    re.compile(r"""(?:r?['"]{1,3})(.*?)(?:['"]{1,3})\s*:\s*['"]languageProvider\.customerStrings\.([a-zA-Z0-9_]+)['"]"""),
    re.compile(r"""\((?:r?['"]{1,3})(.*?)(?:['"]{1,3})\s*,\s*['"]languageProvider\.customerStrings\.([a-zA-Z0-9_]+)['"]\)""")
]

for py_file in py_files:
    try:
        with open(py_file, 'r', encoding='utf-8') as f:
            content = f.read()
            for pattern in patterns:
                for match in pattern.finditer(content):
                    eng_str = match.group(1)
                    var_name = match.group(2)
                    eng_str = eng_str.strip("'\"")
                    var_map[var_name] = eng_str
    except Exception as e:
        pass

# 3. Read flutter analyze output from task log
log_path = r"C:\Users\Kunal\.gemini\antigravity-ide\brain\9b887ad6-68f9-4bc1-a4b5-f64e6451ef89\.system_generated\tasks\task-2599.log"
with open(log_path, 'r', encoding='utf-8') as f:
    analyze_output = f.read()

# 4. Extract missing getters and methods
missing_getters = set()
missing_methods = set()
for match in re.finditer(r"The getter '([a-zA-Z0-9_]+)' isn't defined", analyze_output):
    missing_getters.add(match.group(1))

for match in re.finditer(r"Undefined name '([a-zA-Z0-9_]+)'", analyze_output):
    missing_getters.add(match.group(1))

for match in re.finditer(r"The method '([a-zA-Z0-9_]+)' isn't defined", analyze_output):
    missing_methods.add(match.group(1))

# Also extract from user prompt file if we need
user_prompt = """
purposeHouseholdWork
purposeHouseholdDesc
purposeHouseholdExamples
purposePrivateWork
purposePrivateDesc
purposePrivateExamples
purposeGovernmentWork
purposeGovernmentDesc
purposeGovernmentExamples
selectWorkPurpose
choosePurposeThatBestDescribes
continueBtnLabel
serviceElectrical
serviceCarpentry
serviceCleaning
serviceApplianceRepair
servicePestControl
enterLocationManually
locationHintEg
cancel
save
locationSetTo
pleaseSelectServiceType
pleaseProvideYourLocation
youCanAddUpTo3Photos
listening
emergencyService
getImmediateHelpFromNearbyWorker
needHelpImmediately
connectWithAvailableSkilledWorkerNear
quickHelp
strongerCommunities
noVisitingFee
emergencyRequestsSentDirectly
whatServiceDoYouNeed
selectServiceType
describeTheProblem
brieflyTellUsWhatNeedsUrgentAttention
exampleWaterPipeIsLeaking
tapToSpeak
speakYourProblemInsteadOfTyping
youCanTypeOrSpeak
addPhoto
yourLocation
locationWillBeUsedToFindNearby
current
locationUpdatedSuccessfully
manual
locationRequiredForEmergencyMatching
locationSetPuneMaharashtra
automaticWorkerMatching
afterYouSendRequestWeWillFind
currentlyAvailable
notWorkingOnAnotherJob
skilledForYourSelectedService
nearYourLocation
yourRequestMayBeSentToMultiple
sendEmergencyRequest
advancePaymentInvoiceReady
advancePaid
bulkBookingAdvanceInvoice
bulkBookingHouseholdWork
threeServicesEighteenWorkers
estimationBreakdown
totalLabourCost
totalMaterialCost
cooperativeSocietyTax
visitingChargeAdjusted
totalEstimation
advancePayment25Percent
totalPaidNow
nearbySocieties
selectServicesTitle
totalWorkers
workerAssigned
youCanOnlyUploadUpTo5Photos
takeAPhoto
chooseFromGallery
describeProblemSectionTitle
provideDetailsAboutWork
describeProblemHint
uploadPhotosSectionTitle
optional
addPhotosToHelpSociety
upTo5PhotosInfo
locationOfWorkSectionTitle
whereIsWorkToBeDone
preferredDateSectionTitle
selectDateForWork
selectDate
additionalInstructionsSectionTitle
additionalInstructionsHint
submitRequest
workLocation
bulkBookingRequestSent
viewInvoice
"""
for line in user_prompt.split('\n'):
    line = line.strip()
    if line:
        if line == 'locationSetTo':
            missing_methods.add(line)
        else:
            missing_getters.add(line)

print(f"Found {len(missing_getters)} missing getters and {len(missing_methods)} missing methods.")

def camel_to_english(camel):
    s = re.sub('([A-Z])', r' \1', camel)
    return s[:1].upper() + s[1:]

new_lines = []
for getter in missing_getters:
    eng = var_map.get(getter)
    if not eng:
        eng = camel_to_english(getter)
    
    eng_escaped = eng.replace("'", "\\'")
    line = f"  String get {getter} => _t('{eng_escaped}', '{eng_escaped}', '{eng_escaped}');\n"
    new_lines.append(line)

for method in missing_methods:
    eng = var_map.get(method)
    if not eng:
        eng = camel_to_english(method)
    
    eng_escaped = eng.replace("'", "\\'")
    line = f"  String {method}(String param) => _t('{eng_escaped}: $param', '{eng_escaped}: $param', '{eng_escaped}: $param');\n"
    new_lines.append(line)

dart_path = r"c:\SIH-App\lib\l10n\customer_strings.dart"
with open(dart_path, 'r', encoding='utf-8') as f:
    dart_lines = f.readlines()

# Filter out lines that are already defined so we don't duplicate them
existing_getters = set()
for line in dart_lines:
    match = re.search(r"String get ([a-zA-Z0-9_]+) =>", line)
    if match:
        existing_getters.add(match.group(1))
    match = re.search(r"String ([a-zA-Z0-9_]+)\(", line)
    if match:
        existing_getters.add(match.group(1))

filtered_new_lines = []
for line in new_lines:
    match = re.search(r"String get ([a-zA-Z0-9_]+) =>", line)
    method_match = re.search(r"String ([a-zA-Z0-9_]+)\(", line)
    name = None
    if match:
        name = match.group(1)
    elif method_match:
        name = method_match.group(1)
        
    if name and name not in existing_getters:
        filtered_new_lines.append(line)
        existing_getters.add(name)

insert_idx = -1
for i, line in enumerate(dart_lines):
    if "String _t(String en" in line:
        insert_idx = i
        break

if insert_idx != -1:
    dart_lines = dart_lines[:insert_idx] + filtered_new_lines + ["\n"] + dart_lines[insert_idx:]
    with open(dart_path, 'w', encoding='utf-8') as f:
        f.writelines(dart_lines)
    print(f"Successfully appended {len(filtered_new_lines)} missing items.")
else:
    print("Could not find insertion point.")
