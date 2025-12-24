# =====================================================
# AutoParts Inc. AI Agent Simulation
# Repository: AutoParts-AI-Agents
# Author: Your Name
# Description: Simulates Predictive Maintenance, Quality Control,
# and Production Planning AI Agents for a manufacturing workflow
# =====================================================

# ===========================
# Import Libraries
# ===========================
import numpy as np
import pandas as pd
import random
from datetime import datetime, timedelta
import matplotlib.pyplot as plt

# ===========================
# Task 1: Predictive Maintenance Agent
# ===========================
print("\n===== Predictive Maintenance Agent Simulation =====")

# Simulate sensor readings for 10 machines (temperature and vibration)
np.random.seed(42)
machine_ids = [f"M{i+1}" for i in range(10)]
sensor_data = pd.DataFrame({
    'MachineID': machine_ids,
    'Temperature': np.random.normal(loc=75, scale=5, size=10),
    'Vibration': np.random.normal(loc=0.5, scale=0.1, size=10)
})

# Thresholds for maintenance
TEMP_THRESHOLD = 80
VIBRATION_THRESHOLD = 0.7

# Predictive Maintenance Logic
def check_maintenance(row):
    if row['Temperature'] > TEMP_THRESHOLD or row['Vibration'] > VIBRATION_THRESHOLD:
        return "Maintenance Required"
    else:
        return "Normal Operation"

sensor_data['Status'] = sensor_data.apply(check_maintenance, axis=1)
print(sensor_data)

# Visualize machine statuses
plt.bar(sensor_data['MachineID'], sensor_data['Temperature'], color='skyblue', label='Temp')
plt.axhline(y=TEMP_THRESHOLD, color='red', linestyle='--', label='Temp Threshold')
plt.title("Machine Temperature Monitoring")
plt.xlabel("Machine ID")
plt.ylabel("Temperature (°F)")
plt.legend()
plt.show()

# ===========================
# Task 2: Quality Control Agent
# ===========================
print("\n===== Quality Control Agent Simulation =====")

# Simulate defect detection for 50 components
np.random.seed(42)
components = [f"C{i+1}" for i in range(50)]
# Defect probability (simulate 15% defect rate)
defect_prob = 0.15
defects = np.random.choice([0,1], size=50, p=[1-defect_prob, defect_prob])

quality_data = pd.DataFrame({
    'ComponentID': components,
    'Defective': defects
})

# Quality Control Logic
quality_data['InspectionResult'] = quality_data['Defective'].apply(lambda x: "Defective" if x==1 else "OK")
print(quality_data.head(10))

# Visualize defects
plt.hist(quality_data['Defective'], bins=2, color='orange', rwidth=0.5)
plt.xticks([0,1], ['OK','Defective'])
plt.title("Quality Control Inspection Results")
plt.ylabel("Count")
plt.show()

# ===========================
# Task 3: Production Planning Agent
# ===========================
print("\n===== Production Planning Agent Simulation =====")

# Simulate 3 production lines and 30 tasks
lines = ['Line1','Line2','Line3']
tasks = [f"T{i+1}" for i in range(30)]

# Randomly assign tasks to lines considering customization factor
def assign_task(task_id):
    return random.choice(lines)

production_plan = pd.DataFrame({
    'TaskID': tasks,
    'AssignedLine': [assign_task(t) for t in tasks],
    'Priority': np.random.choice(['High','Medium','Low'], size=30, p=[0.3,0.5,0.2])
})

print(production_plan.head(10))

# Visualize task distribution
task_counts = production_plan['AssignedLine'].value_counts()
plt.bar(task_counts.index, task_counts.values, color='green')
plt.title("Task Distribution Across Production Lines")
plt.xlabel("Production Line")
plt.ylabel("Number of Tasks")
plt.show()

# ===========================
# Summary & Agent Integration
# ===========================
print("\n===== Simulation Summary =====")
print(f"Machines needing maintenance: {sensor_data[sensor_data['Status']=='Maintenance Required'].shape[0]}")
print(f"Defective components detected: {quality_data[quality_data['Defective']==1].shape[0]}")
print(f"Total production tasks assigned: {production_plan.shape[0]}")
print("\nSimulation complete. Agents are coordinating predictive maintenance, quality control, and production planning.\n")

# =====================================================
# End of AutoParts Inc. AI Agent Simulation
# =====================================================
