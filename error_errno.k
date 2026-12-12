namespace error_errno;

import std;

fn from_errno(code: i64, darwin: bool) -> const u8[:] {
    if code == 0 { return "OK"; } if code == 1 { return "EPERM"; } if code == 2 { return "ENOENT"; } if code == 4 { return "EINTR"; } if code == 5 { return "EIO"; } if code == 9 { return "EBADF"; }
    if code == (if darwin { 35 } else { 11 }) { return "EAGAIN"; }
    if code == 12 { return "ENOMEM"; } if code == 13 { return "EACCES"; } if code == 17 { return "EEXIST"; } if code == 20 { return "ENOTDIR"; } if code == 21 { return "EISDIR"; } if code == 22 { return "EINVAL"; } if code == 28 { return "ENOSPC"; } if code == 32 { return "EPIPE"; } return "UNKNOWN";
}
fn describe(code: i64, darwin: bool) -> u8[>..] { return str(from_errno(code, darwin), " (", code, ")"); }
