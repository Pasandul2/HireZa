package model;

import java.util.Date;

public class RecruiterActivityLog {
    private int logId;
    private int recruiterId;
    private int applicationId;
    private String action;
    private Date actionDate;

    public int getLogId() { return logId; }
    public void setLogId(int logId) { this.logId = logId; }

    public int getRecruiterId() { return recruiterId; }
    public void setRecruiterId(int recruiterId) { this.recruiterId = recruiterId; }

    public int getApplicationId() { return applicationId; }
    public void setApplicationId(int applicationId) { this.applicationId = applicationId; }

    public String getAction() { return action; }
    public void setAction(String action) { this.action = action; }

    public Date getActionDate() { return actionDate; }
    public void setActionDate(Date actionDate) { this.actionDate = actionDate; }
}