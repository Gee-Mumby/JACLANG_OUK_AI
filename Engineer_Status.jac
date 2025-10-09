"""Engineer Availability Status System"""

import from byllm.llm { Model }


glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);


"""Suggest a status update based on context using LLM"""
def suggest_status(current_status: str, schedule: str) -> str by llm();


walker EngineerStatus {
    has name: str;
    has specialization: str;
    has status: str = "Offline";

    can start with engineer entry;
    can update_status with engineer entry;
    can show_status with engineer entry;
}


node engineer {
    has name: str;
    has specialization: str;
    has status: str = "Offline";
    has schedule: str = "No upcoming tasks";
}


# Predefined statuses
glob statuses = [
    "Available",
    "Busy",
    "Away",
    "On Site",
    "Offline"
];


# CLI entry point
with entry:__main__ {
    let eng = root ++> engineer(
        name="Alex",
        specialization="Civil Engineer",
        status="Available",
        schedule="Site visit at 2pm"
    );
    eng spawn EngineerStatus("Alex", "Civil Engineer");
}


impl EngineerStatus.start{
    print("Engineer:", self.name, "| Specialization:", self.specialization);
    visit here;
}


impl EngineerStatus.show_status{
    print("Current status for", here.name, "is:", here.status);
    print("Schedule:", here.schedule);
    print("LLM Suggestion:", suggest_status(here.status, here.schedule));
}


impl EngineerStatus.update_status{
    print("Current status:", here.status);
    print("Available statuses:", statuses);
    # For demo, let's update to "On Site"
    here.status = "On Site";
    print("Status updated to:", here.status);
    print("LLM Suggestion:", suggest_status(here.status, here.schedule));
}
