// ============================================================================
// CHRONOS PRODUCTIVITY SUITE - C# MVVM ARCHITECTURE SPEC (.NET 9 / WINUI 3)
// Illustrates Dependency Injection, Reactive ObservableProperties, and RelayCommands
// ============================================================================

using System;
using System.Collections.ObjectModel;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace ChronosSuite.ViewModels
{
    public partial class MainViewModel : ObservableObject
    {
        // Reactive state property
        [ObservableProperty]
        private string _activeTabTitle = "داشبورد اصلی";

        [ObservableProperty]
        private double _dailyProgressPercent = 0.0; // Clean initial state

        [ObservableProperty]
        private bool _isDarkMode = false;

        public ObservableCollection<TaskItemViewModel> TodayTasks { get; } = new();

        public MainViewModel()
        {
            // Production clean state (Empty collections)
        }

        [RelayCommand]
        public void SwitchTheme()
        {
            IsDarkMode = !IsDarkMode;
            // Native WinUI 3 Theme API trigger here
        }

        [RelayCommand]
        public async Task RecordTimerActivityAsync(TimeLogRequest request)
        {
            // Scenario Implementation:
            // "این زمان برای چه فعالیتی ثبت شود؟"
            // Saves session to local encrypted SQLite database
            await Task.Delay(100); // Simulate DB Save
            DailyProgressPercent = Math.Min(100, DailyProgressPercent + 5);
        }
    }

    public class TaskItemViewModel : ObservableObject
    {
        public string Title { get; set; } = string.Empty;
        public bool IsCompleted { get; set; }
    }

    public record TimeLogRequest(string ActivityTitle, string CategoryId, int DurationMinutes);
}
