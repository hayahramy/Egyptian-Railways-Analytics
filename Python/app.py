
import streamlit as st
import pandas as pd
import plotly.express as px

# ----------------------------------
# 1. PAGE CONFIGURATION
# ----------------------------------

st.set_page_config(
    page_title="Egypt Trains Dashboard",
    page_icon="🚆",
    layout="wide"
)

# ----------------------------------
# 2. COLORS
# ----------------------------------

NAVY = "#0B1F35"
BURGUNDY = "#781018"
BEIGE = "#F8E8D8"
GOLD = "#C99A5B"
TEAL = "#477C80"

# ----------------------------------
# 3. LOAD THE DATA MODEL
# ----------------------------------

@st.cache_data
def load_data():

    folder = "model_tables"

    fact = pd.read_csv(
        f"{folder}/Fact_Train_Operations.csv"
    )

    dim_date = pd.read_csv(
        f"{folder}/Dim_Date.csv",
        parse_dates=["Full_Date"]
    )

    dim_train = pd.read_csv(
        f"{folder}/Dim_Train.csv"
    )

    dim_route = pd.read_csv(
        f"{folder}/Dim_Route.csv"
    )

    dim_station = pd.read_csv(
        f"{folder}/Dim_Station.csv"
    )

    dim_weather = pd.read_csv(
        f"{folder}/Dim_Weather.csv"
    )

    dim_delay = pd.read_csv(
        f"{folder}/Dim_Delay_Reason.csv"
    )

    dim_time = pd.read_csv(
        f"{folder}/Dim_Time_Of_Day.csv"
    )

    # Reconstruct the analytical dataset
    data = (
        fact
        .merge(dim_date, on="Date_Key", validate="many_to_one")
        .merge(dim_train, on="Train_Key", validate="many_to_one")
        .merge(dim_route, on="Route_Key", validate="many_to_one")
        .merge(dim_station, on="Station_Key", validate="many_to_one")
        .merge(dim_weather, on="Weather_Key", validate="many_to_one")
        .merge(dim_delay, on="Delay_Reason_Key", validate="many_to_one")
        .merge(dim_time, on="Time_Of_Day_Key", validate="many_to_one")
    )

    data["Revenue_EGP"] = (
        data["Ticket_Price_EGP"] *
        data["Passengers_Count"]
    )

    return data


data = load_data()

# ----------------------------------
# 4. DASHBOARD HEADER
# ----------------------------------

st.title("🚆 Egypt Trains 2025")

st.subheader(
    "Reliability & Operations Dashboard"
)

st.caption(
    "How reliable are the trains, and what drives the delays?"
)

st.divider()

# ----------------------------------
# 5. SIDEBAR FILTERS
# ----------------------------------

st.sidebar.title("Dashboard Filters")

min_date = data["Full_Date"].min().date()
max_date = data["Full_Date"].max().date()

selected_dates = st.sidebar.date_input(
    "Date Range",
    value=(min_date, max_date),
    min_value=min_date,
    max_value=max_date
)

selected_routes = st.sidebar.multiselect(
    "Route",
    sorted(data["Route_Name"].dropna().unique()),
    default=sorted(data["Route_Name"].dropna().unique())
)

selected_trains = st.sidebar.multiselect(
    "Train Type",
    sorted(data["Train_Type"].dropna().unique()),
    default=sorted(data["Train_Type"].dropna().unique())
)

selected_weather = st.sidebar.multiselect(
    "Weather",
    sorted(data["Weather_Condition"].dropna().unique()),
    default=sorted(data["Weather_Condition"].dropna().unique())
)

# ----------------------------------
# 6. FILTER DATA
# ----------------------------------

if len(selected_dates) == 2:

    start_date, end_date = selected_dates

    filtered = data[
        (data["Full_Date"].dt.date >= start_date) &
        (data["Full_Date"].dt.date <= end_date) &
        (data["Route_Name"].isin(selected_routes)) &
        (data["Train_Type"].isin(selected_trains)) &
        (data["Weather_Condition"].isin(selected_weather))
    ].copy()

else:
    filtered = data.iloc[0:0].copy()


if filtered.empty:

    st.warning("No data available for the selected filters.")

    st.stop()


# ----------------------------------
# 7. CALCULATIONS
# ----------------------------------

# One record per trip for trip-level KPIs
trips = filtered.drop_duplicates("Trip_ID")

total_trips = trips["Trip_ID"].nunique()

delayed_trips = trips.loc[
    trips["Is_Delayed"] == 1, "Trip_ID"
].nunique()

delay_rate = (
    delayed_trips / total_trips * 100
    if total_trips else 0
)

avg_delay = filtered.loc[
    filtered["Is_Delayed"] == 1,
    "Delay_Minutes"
].mean()

total_revenue = filtered["Revenue_EGP"].sum()

total_passengers = filtered["Passengers_Count"].sum()

# ----------------------------------
# 8. KPI CARDS
# ----------------------------------

st.subheader("Key Performance Indicators")

c1, c2, c3, c4 = st.columns(4)

c1.metric(
    "Total Trips",
    f"{total_trips:,}"
)

c2.metric(
    "Delayed Trips",
    f"{delayed_trips:,}"
)

c3.metric(
    "Delay Rate",
    f"{delay_rate:.1f}%"
)

c4.metric(
    "Average Delay",
    f"{avg_delay:.1f} min" if pd.notna(avg_delay) else "N/A"
)

c5, c6 = st.columns(2)

c5.metric(
    "Total Passengers (stop records)",
    f"{total_passengers:,}"
)

c6.metric(
    "Estimated Revenue",
    f"{total_revenue:,.0f} EGP"
)

st.divider()

# ----------------------------------
# 9. RELIABILITY ANALYSIS
# ----------------------------------

st.header("1. Train Reliability")

# Delayed vs on-time trips
on_time = total_trips - delayed_trips

reliability = pd.DataFrame({
    "Status": ["On Time", "Delayed"],
    "Trips": [on_time, delayed_trips]
})

# Delay rate by weather (stop-level)
weather_delay = (
    filtered.groupby("Weather_Condition")["Is_Delayed"]
    .mean()
    .mul(100)
    .reset_index(name="Delay Rate")
)

# Delay rate by time of day (stop-level)
time_order = ["Morning", "Afternoon", "Evening", "Night"]

time_delay = (
    filtered.groupby("Time_Of_Day")["Is_Delayed"]
    .mean()
    .mul(100)
    .reindex(time_order)
    .dropna()
    .reset_index(name="Delay Rate")
)

col1, col2, col3 = st.columns(3)

with col1:

    fig = px.pie(
        reliability,
        names="Status",
        values="Trips",
        hole=0.55,
        color="Status",
        color_discrete_map={
            "On Time": TEAL,
            "Delayed": BURGUNDY
        },
        title="On Time vs Delayed Trips"
    )

    st.plotly_chart(fig, use_container_width=True)

with col2:

    fig = px.bar(
        weather_delay,
        x="Weather_Condition",
        y="Delay Rate",
        title="Delay Rate by Weather",
        color_discrete_sequence=[BURGUNDY]
    )

    st.plotly_chart(fig, use_container_width=True)

with col3:

    fig = px.bar(
        time_delay,
        x="Time_Of_Day",
        y="Delay Rate",
        title="Delay Rate by Time of Day",
        color_discrete_sequence=[GOLD]
    )

    st.plotly_chart(fig, use_container_width=True)

st.divider()

# ----------------------------------
# 10. OPERATIONAL ANALYSIS
# ----------------------------------

st.header("2. Network Operations")

# Trips by departure period
trips_period = (
    trips["Trip_Departure_Period"]
    .value_counts()
    .reindex(["Morning", "Afternoon", "Evening"])
    .dropna()
    .rename_axis("Departure Period")
    .reset_index(name="Trips")
)

# Average passengers by train type
passengers_train = (
    filtered.groupby("Train_Type")["Passengers_Count"]
    .mean()
    .reset_index(name="Average Passengers")
)

col1, col2 = st.columns(2)

with col1:

    fig = px.bar(
        trips_period,
        x="Departure Period",
        y="Trips",
        title="Trips by Departure Period",
        color_discrete_sequence=[NAVY]
    )

    st.plotly_chart(fig, use_container_width=True)

with col2:

    fig = px.bar(
        passengers_train,
        x="Train_Type",
        y="Average Passengers",
        title="Average Passengers by Train Type",
        color_discrete_sequence=[TEAL]
    )

    st.plotly_chart(fig, use_container_width=True)

st.divider()

# ----------------------------------
# 11. BUSINESS ANALYSIS
# ----------------------------------

st.header("3. Revenue Analysis")

# Revenue per day by month
monthly_revenue = (
    filtered.groupby("Month_Number")
    .agg(
        Revenue=("Revenue_EGP", "sum"),
        Days=("Full_Date", "nunique")
    )
    .reset_index()
)

monthly_revenue["Revenue Per Day"] = (
    monthly_revenue["Revenue"] /
    monthly_revenue["Days"]
)

month_names = {
    1: "Jan", 2: "Feb", 3: "Mar",
    4: "Apr", 5: "May", 6: "Jun",
    7: "Jul", 8: "Aug", 9: "Sep",
    10: "Oct", 11: "Nov", 12: "Dec"
}

monthly_revenue["Month"] = (
    monthly_revenue["Month_Number"].map(month_names)
)


# Revenue by route
route_revenue = (
    filtered.groupby("Route_Name")["Revenue_EGP"]
    .sum()
    .sort_values(ascending=False)
    .reset_index()
)

col1, col2 = st.columns(2)

with col1:

    fig = px.line(
        monthly_revenue,
        x="Month",
        y="Revenue Per Day",
        markers=True,
        title="Estimated Revenue per Day by Month",
        color_discrete_sequence=[BURGUNDY]
    )

    st.plotly_chart(fig, use_container_width=True)

with col2:

    fig = px.bar(
        route_revenue,
        x="Revenue_EGP",
        y="Route_Name",
        orientation="h",
        title="Estimated Revenue by Route",
        color_discrete_sequence=[TEAL]
    )

    fig.update_layout(yaxis={"categoryorder": "total ascending"})

    st.plotly_chart(fig, use_container_width=True)

# ----------------------------------
# 12. DETAILED DATA
# ----------------------------------

with st.expander("Explore Detailed Data"):

    st.dataframe(
        filtered,
        use_container_width=True
    )
