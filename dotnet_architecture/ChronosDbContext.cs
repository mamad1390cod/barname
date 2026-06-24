// ============================================================================
// CHRONOS PRODUCTIVITY SUITE - .NET 9 ENTITY FRAMEWORK CORE CONTEXT
// Clean Architecture Domain / Persistence Layer Spec
// ============================================================================

using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace ChronosSuite.Persistence
{
    public class ChronosDbContext : DbContext
    {
        private readonly string _databasePath;
        private readonly string _encryptionKey;

        public DbSet<CategoryEntity> Categories { get; set; } = null!;
        public DbSet<TaskEntity> Tasks { get; set; } = null!;
        public DbSet<GoalEntity> Goals { get; set; } = null!;
        public DbSet<HabitEntity> Habits { get; set; } = null!;
        public DbSet<TimeLogEntity> TimeLogs { get; set; } = null!;
        public DbSet<NoteEntity> Notes { get; set; } = null!;

        public ChronosDbContext(string databasePath, string encryptionKey)
        {
            _databasePath = databasePath;
            _encryptionKey = encryptionKey;
        }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            // Configure SQLite with Microsoft.Data.Sqlite encryption password (AES-256)
            var connectionString = $"Data Source={_databasePath};Password={_encryptionKey}";
            optionsBuilder.UseSqlite(connectionString);
        }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<CategoryEntity>().HasKey(c => c.Id);
            modelBuilder.Entity<TaskEntity>().HasKey(t => t.Id);
            
            modelBuilder.Entity<TaskEntity>()
                .HasOne(t => t.Category)
                .WithMany()
                .HasForeignKey(t => t.CategoryId)
                .OnDelete(DeleteBehavior.Restrict);

            modelBuilder.Entity<TimeLogEntity>()
                .HasIndex(l => l.LogDate);
        }
    }

    public class CategoryEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Name { get; set; } = string.Empty;
        public string ColorHex { get; set; } = "#E0F2FE";
        public string IconName { get; set; } = "BookOpen";
    }

    public class TaskEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Title { get; set; } = string.Empty;
        public string? Description { get; set; }
        public string CategoryId { get; set; } = string.Empty;
        public CategoryEntity Category { get; set; } = null!;
        public string Priority { get; set; } = "medium";
        public string? StartTime { get; set; }
        public string? EndTime { get; set; }
        public DateTime TaskDate { get; set; }
        public bool IsCompleted { get; set; }
    }

    public class GoalEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Title { get; set; } = string.Empty;
        public double TargetValue { get; set; }
        public double CurrentValue { get; set; }
        public string Unit { get; set; } = "ساعت";
        public string CategoryId { get; set; } = string.Empty;
    }

    public class HabitEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Title { get; set; } = string.Empty;
        public int CurrentStreak { get; set; }
        public int LongestStreak { get; set; }
    }

    public class TimeLogEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string ActivityTitle { get; set; } = string.Empty;
        public string CategoryId { get; set; } = string.Empty;
        public int DurationMinutes { get; set; }
        public DateTime LogDate { get; set; }
    }

    public class NoteEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Title { get; set; } = string.Empty;
        public string ContentMarkdown { get; set; } = string.Empty;
        public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
    }
}
