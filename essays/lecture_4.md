## Avoiding the RAID Write Hole problem

### Question

Explain the write hole problem in detail and explain some different methods to avoid the RAID write hole problem.

### Answer

One of the problematic aspects associated with RAID arrays is so-called "Write hole problem", which can happen if a power failure occurs during the write. In this case it is impossible to determine which of data or parity blocks have been written to the disks and which have not and parity data does not match to the rest of the data in the stripe.

In practice, risk of that problem can be reduced to the acceptable level using next technics:
* Using uninterruptable power supply or battery backup unit. This allows to save write cache content of a controller if a power failure occurs. All the write operations, which are in the cache and are not completed, will be done after the powering system up.
* Regularly synchronization, when parity values are recalculated. Synchronization destroys all the write holes accumulated during the operation. Once synchronization completes, redundant data will exactly match user data. In the same time synchronization detects bad sectors in rarely used areas of an array. 

In order to completely avoid the write hole problem, you need to provide write atomicity, when operation is either fully completed or is not done at all. If the atomic operation is interrupted because of external reasons, it is guaranteed that a system stays in original or in final state. However, in a system consisting of several independent devices, atomicity can't exist, and transactions should be used, but there is expensive overhead to provide transaction atomicity.

Another option to avoid this problem is to use special file systems, such as ZFS or btrfs, which is a hybrid of a file system and a RAID. With using "copy-on-write" its provide write atomicity. However, this technology requires a special type of RAID (RAID-Z) and cannot be reduced to a combination of common RAID types.

## Links

https://www.raid-recovery-guide.com/raid5-write-hole.aspx