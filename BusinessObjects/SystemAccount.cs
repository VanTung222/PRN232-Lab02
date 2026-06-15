using System;
using System.Collections.Generic;

namespace BusinessObjects;

public partial class SystemAccount
{
    public int AccountId { get; set; }

    public string AccountPassword { get; set; } = null!;

    public string EmailAddress { get; set; } = null!;

    public string? AccountNote { get; set; }

    public int Role { get; set; }
}
