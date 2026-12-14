def report(releases, lead, failed, recovery, fixes):
    assert releases > 0 and 0 <= failed <= releases and 0 <= fixes <= releases
    return (releases/4, lead, failed/releases, recovery, fixes/releases)

a = report(20, 9, 1, 30, 2)
b = report(32, 5, 4, 48, 6)
ok = b[0] > a[0] and b[1] < a[1] and all(
    b[i] <= a[i] for i in [2, 3, 4])
print(a, b, "расширить:", ok)
