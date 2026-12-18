Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624418;
	b=iKjWp4ovgBvKHJJTPSpaOdSiYaJtU7rTyiBCDBQoBC7VeGrWAkjsZqycmhkhjFpIhjTn
	 L0ch/AZHKt7CJgia7lSjsa8b+2erGzHAZ5xqsMZjiP4/kSPVfyyr02phqQ92EyGIWU4b9
	 hozhs1W1ypb5mXyhpogZWMWBdOzY7CSegOi4N8M4YlRMdajPGUeb96+v17Pz8Wj/GPZlC
	 OeK2zhbBx0aYhYnGPcbNfx3mrPe7AfO9cgtHy/uvjN/+5sQqPJpgm6IB6U5YRU7tBRc2s
	 TX1Y/PAosfwJFzRgaoGdnyDCXv18NI6ToataIZTapHtq21g6sLUrqnpSynOCSPw9AkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jdIJoMLQtgkabw5nUiEeJme53kw2Z8vFZT1xQqmS+ho=;
	b=oCX7d09iDxT6a9RFIwNqDNIechRMFIv16NO5L5DYT19McYh1h5PPosgwBUEOBNzLDafo
	 z14LmyQtuk3iG6tdOhRQMAA81xdg4UPSuMF3afByLY5occ5AKEZlP6Lr0EQaCBCk4Gl4O
	 lS11f1y7m15rQHsF3OA/Rx7gN6TgAWb5Nx2g51YyHAWQ3P5kU1Aw+P+/fO2pfAEOmSXbL
	 jEO7ggWtUG5b2TYloi0lEaUJF2Cs9R9USZ6InDKkuZmbWDX1XLy9Z2f7ySRt54IkCv11O
	 pf1WPrJtd+aSyWRRa6aurFDJYThtjfG5Z/x4GaveDaPsdJgCN9/i6lq0ekTPc1kCX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7SMHV+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D8D606A32D;
	Fri, 18 Dec 2026 20:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7SMHV+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D761F000D9;
	Fri, 18 Dec 2026 20:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624418;
	bh=jdIJoMLQtgkabw5nUiEeJme53kw2Z8vFZT1xQqmS+ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7SMHV+4KTlPhf2JypIK+LXLsgm2tXPlF3HuaIUCtjqZml7UjWBtY2v/M/sXWtoiu
	 l854OAKa2zvQK/yZR7am79L/SQwlcw0jVSwc6Eq7eQYVHtSKbOFb8AnitludURt4z7
	 s24AspjGxnAfhry2qEqypBoDEp5pU7xz5BnTck+B0LUhNsg2Nkogy3Cc18OuEJCIWU
	 CKze7z3FL9wN5cLOokqxG3x+1IrePBJAbPBtFncK0tZ1ieRMbdFiBh3keliKVjyvoN
	 AE0s5yHWpK8o2ovf4K4HiPan5uF1QEUHaDD6VLTsh0MsQusNHGC7MWkQwCX4dEW0SH
	 91b9j35E/9vjg==
Message-ID: <sashiko-outbox-278614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 79/83] selftests/pipe: test with a FUSE server that
 doesn't answer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-79-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-79-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:06:57 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] selftests/pipe: F_SETPIPE_SZ assertions fail unprivileged on
  64K pages
- [Medium] selftests/pipe: one-shot fuse_stall_release() races with
  FUSE_READ arrival
- [Low] selftests/pipe: incomplete error-path cleanup in
  fuse_stall_mount()
- [Low] selftests/pipe: temporary directory leak on error in
  mount_fuse_dev()
- [Low] selftests/pipe: FIXTURE_TEARDOWN(fuse) kills already-reaped
  self->holder
- [Low] selftests/pipe: signed %d uid/gid formatting and real vs
  effective IDs
- [Low] selftests/pipe: mount_fuse_dev() and dev_splice tests leak /tmp
  dirs
- [Low] selftests/pipe: FIXTURE_SETUP(fuse) assertion failures leak /tmp
  mount dir
- [Low] selftests/pipe: forked children inherit fs.ctl and defeat
  POLLHUP cleanup
- [Low] selftests/pipe: non-atomic shared-memory race on *got in
  stalled_write_wakes()
- [Low] selftests/pipe: unchecked MS_PRIVATE and allow_other can expose
  FUSE mount
- [Low] selftests/pipe: single-variant tests on FIXTURE(fuse) waste 66
  mount cycles
--

commit 1dee3115b153dad07c40b03a58f1b7a9149ce0d7
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test with a FUSE server that doesn't answer

This commit adds a minimal stalling FUSE server helper (fuse_stall.h) and
a pipe_fuse selftest that checks pipe operations, page faults, resizing,
and splice behavior while a FUSE server holds back read or write replies.

> diff --git a/tools/testing/selftests/pipe/fuse_stall.h b/tools/testing/se=
lftests/pipe/fuse_stall.h
> new file mode 100644
> index 0000000000000..b3223446c7204
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/fuse_stall.h

[ ... ]

> +/* Mount it. Needs CAP_SYS_ADMIN over the mount namespace. Returns 0 or =
-errno. */
> +static int fuse_stall_mount(struct fuse_stall *fs, unsigned int stall)
> +{
> +	char opts[128];
> +	int fd, ctl[2];
> +
> +	snprintf(fs->mnt, sizeof(fs->mnt), "/tmp/fuse-stall-%d-XXXXXX", getpid(=
));
> +	if (!mkdtemp(fs->mnt))
> +		return -errno;
> +	snprintf(fs->file, sizeof(fs->file), "%s/f", fs->mnt);
> +	snprintf(fs->stream, sizeof(fs->stream), "%s/s", fs->mnt);
> +
> +	fd =3D open("/dev/fuse", O_RDWR | O_CLOEXEC);
> +	if (fd < 0)
> +		return -errno;
> +	if (pipe2(ctl, O_CLOEXEC)) {
> +		close(fd);
> +		return -errno;
> +	}

[ ... ]

> +	/* The device can only be polled once it belongs to a mount. */
> +	fs->server =3D fork();
> +	if (fs->server < 0)
> +		return -errno;

[Severity: Low]
Can these error paths in fuse_stall_mount() leak the temporary directory
created by mkdtemp(), or the mount and file descriptors?

When open("/dev/fuse") or pipe2() fails, fs->mnt is left behind in /tmp; if
FUSE is unavailable, each skipped test variant leaves an empty
/tmp/fuse-stall-* directory.  On pipe2() failure, close(fd) can also clobber
errno before returning -errno.  If fork() fails after mount() succeeds,
fs->mnt stays mounted and fd, ctl[0], ctl[1], and fs->mnt are all leaked.

> diff --git a/tools/testing/selftests/pipe/pipe_fuse.c b/tools/testing/sel=
ftests/pipe/pipe_fuse.c
> new file mode 100644
> index 0000000000000..ce460c40c049b
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_fuse.c

[ ... ]

> +/* Become able to mount. Without privileges that takes a user namespace.=
 */
> +static int become_mounter(void)
> +{
> +	uid_t uid =3D getuid();
> +	gid_t gid =3D getgid();
> +	char map[64];
> +
> +	if (!geteuid())
> +		return unshare(CLONE_NEWNS);
> +
> +	if (unshare(CLONE_NEWUSER | CLONE_NEWNS))
> +		return -1;
> +	snprintf(map, sizeof(map), "0 %d 1", uid);
> +	if (write_file("/proc/self/uid_map", map))
> +		return -1;
> +	write_file("/proc/self/setgroups", "deny");
> +	snprintf(map, sizeof(map), "0 %d 1", gid);
> +	return write_file("/proc/self/gid_map", map);
> +}

[Severity: Low]
Should become_mounter() use geteuid()/getegid() and format uid_t/gid_t with
%u?

new_idmap_permitted() validates unprivileged single-entry idmaps against
cred->euid and cred->egid, so using getuid()/getgid() fails with EPERM when
real and effective IDs differ.  Formatting unsigned 32-bit IDs with signed =
%d
also produces negative numbers for IDs >=3D 2^31 and fails with EINVAL here=
 as
well as in the FUSE mount options in fuse_stall_mount() and mount_fuse_dev(=
).

[ ... ]

> +	if (become_mounter())
> +		SKIP(return, "can't get a mount namespace");
> +	/* Keep the mount to ourselves. */
> +	mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);

[Severity: Low]
Should the return value of the MS_REC | MS_PRIVATE remount on / be checked?

When run as root inside a chroot where / is not a mountpoint,
do_change_type() fails with EINVAL, leaving /tmp with shared propagation.
The stalling FUSE mount then propagates into the host mount namespace, and
because fuse_stall_mount() passes allow_other with 0755/0666 modes in
fuse_stall_attr(), other local users can access it.  Dropping allow_other
(all test processes share the mounter's UID/GID) and checking the remount
avoids exposing the mount.

> +	if (fuse_stall_mount(&self->fs, variant->stall))
> +		SKIP(return, "can't mount a FUSE filesystem");
> +	self->mounted =3D true;
> +	self->file =3D open(self->fs.file, O_RDONLY);
> +	ASSERT_GE(self->file, 0);

[Severity: Low]
Does an ASSERT failure in FIXTURE_SETUP(fuse) after fuse_stall_mount() leak
the /tmp/fuse-stall-* directory?

In __TEST_F_IMPL() (kselftest_harness.h), no_teardown remains true until
fixture setup succeeds, so an assertion failure on open(), pipe2(), write(),
fork(), or wait_parked() exits without running FIXTURE_TEARDOWN(fuse) or
fuse_stall_umount().

[ ... ]

> +	self->holder =3D fork();
> +	ASSERT_GE(self->holder, 0);
> +	if (!self->holder) {
> +		int in, out, file;
> +		ssize_t n =3D -1;
> +		char *map;
> +
> +		/* Open our own blocking files for the pipe. */
> +		in =3D open(self->rd_path, O_RDONLY);
> +		out =3D open(self->wr_path, O_WRONLY);
> +		file =3D open(self->fs.file, O_RDWR);
> +		if (in < 0 || out < 0 || file < 0)
> +			_exit(1);
> +		close(self->rd);
> +		close(self->wr);
> +		close(ready[0]);

[Severity: Low]
Does leaving self->fs.ctl open in self->holder defeat fuse_stall_serve()'s
POLLHUP exit path?

ctl is created with O_CLOEXEC, which does not close across fork(), and
neither self->holder nor the other FUSE-blocking helper children close
self->fs.ctl.  If setup aborts on an assertion (for example in wait_parked(=
))
or the test exits without teardown, the blocked child holds the ctl write e=
nd
open, so fuse_stall_serve() never sees POLLHUP and both orphaned processes
deadlock indefinitely.

[ ... ]

> +FIXTURE_TEARDOWN(fuse)
> +{
> +	if (!self->mounted)
> +		return;
> +	/* The holder can't be killed before the server has answered. */
> +	fuse_stall_release(&self->fs, 1);
> +	kill(self->holder, SIGKILL);
> +	waitpid(self->holder, NULL, 0);
> +	close(self->file);
> +	fuse_stall_umount(&self->fs);
> +	close(self->rd);
> +	close(self->wr);
> +}

[Severity: Low]
Can FIXTURE_TEARDOWN(fuse) send SIGKILL to a recycled PID?

The completes, dev_splice_waits, dev_splice_nonblock, and dev_splice_uring
tests already reap self->holder with waitpid() without clearing self->holde=
r,
so teardown unconditionally calls kill(self->holder, SIGKILL) on an
already-reaped PID.  Clearing self->holder after waitpid() and guarding
kill()/waitpid() with self->holder > 0 prevents signaling an unrelated
process.

[ ... ]

> +TEST_F(fuse, write_fault_one_piece)
> +{
> +	struct pollfd pfd =3D { .events =3D POLLIN };
> +	unsigned char in[4 * CHUNK];
> +	int p[2], avail =3D -1, status;
> +	pid_t pid;
> +
> +	if (!self->mounted)
> +		SKIP(return, "no FUSE mount");
> +	if (variant->kind !=3D HOLDER_WRITE_FROM_MAPPING)
> +		SKIP(return, "only with a server that sits on reads");

[Severity: Low]
Is attaching the single-variant tests to the four-variant FIXTURE(fuse) wor=
th
the extra mount and teardown overhead?

Of the 27 TEST_F(fuse, ...) tests, 22 immediately SKIP() on 3 of the 4
variants, but the harness still runs full FIXTURE_SETUP(fuse) and
FIXTURE_TEARDOWN(fuse) for all 66 skipped runs: mount namespace setup, FUSE
mount/umount with synchronize_rcu_expedited(), server and holder forks, and
the 20 ms wait_parked() sleep.  Nineteen of those tests also never use
self->holder on their active variant.  Splitting them into non-variant
fixtures would keep runtime well under the 45-second default kselftest
timeout on slower or debug kernels.

[ ... ]

> +		done +=3D n;
> +		*got =3D done;

[ ... ]

> +	while (*got < (size_t)filled * CHUNK && now_ms() < end)
> +		usleep(1000);
> +	ASSERT_EQ(*got, (size_t)filled * CHUNK);

[Severity: Low]
Is there a data race on *got between start_consumer() and
stalled_write_wakes()?

got points to MAP_SHARED memory written by the child with a plain store and
polled by the parent with plain loads under -O2.  Using __atomic_store_n()
and __atomic_load_n(), as ring_submit() and ring_reap() already do, avoids
undefined behavior and compiler hoisting.

[ ... ]

> +	/* Space for both of them and one wakeup which the first one gets. */
> +	ASSERT_EQ(read(p[0], in, sizeof(in)), sizeof(in));
> +
> +	b =3D wait_exit(second);
> +	still =3D waitpid(first, &status, WNOHANG);
> +	fuse_stall_release(&self->fs, 0);
> +	a =3D wait_exit(first);

[Severity: Medium]
Can the one-shot fuse_stall_release(&self->fs, 0) race with first's FUSE_RE=
AD
and cause a lost wakeup?

Because the pipe is full when start_stalled_writer() runs, wait_asleep(firs=
t)
returns while first is blocked on the full pipe rather than in FUSE.  Once
the parent drains 3 pages, anon_pipe_write_unlocked() reserves 2 slots, wak=
es
second in pipe_write_unlock(), and calls cond_resched() before faulting user
memory in anon_pipe_write_copy():

first (writer)       second (writer)      parent / fuse_stall_serve()
                                          read(p[0], ...)
anon_pipe_write_unlocked()
  reserve 2 slots
  pipe_write_unlock()
                     write(p[1], ...)
                     _exit(0)
  cond_resched()
                                          wait_exit(second) -> 0
                                          fuse_stall_release(..., 0)
                                          server handles 'r' (nparked=3D0)
  anon_pipe_write_copy()
    fault -> FUSE_READ
                                          server parks FUSE_READ
                                            <-- no release arrives

wait_exit(first) then times out and fails the test.

Independently, fuse_stall_serve() handles ctl (pfd[1]) before draining
/dev/fuse (pfd[0]).  If both are ready when poll() returns, a one-shot 'r'
release is consumed before an already-queued FUSE_READ is read and parked,
which can hang any test calling fuse_stall_release(&self->fs, 0).

[ ... ]

> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, 2 * size), 2 * size);

[ ... ]

> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, 32 * CHUNK), 32 * CHUNK);

[Severity: Medium]
Will these F_SETPIPE_SZ assertions fail with EPERM when run unprivileged on
64 KiB page kernels?

pipe_set_size() rejects growing a pipe above pipe_max_size (default 1 MiB)
unless capable(CAP_SYS_RESOURCE) succeeds in init_user_ns, which
become_mounter()'s user namespace does not grant.  On 64 KiB page
architectures the default 16-page pipe is already 1 MiB, so growing to
2 * size or 32 * CHUNK (2 MiB) fails with EPERM.  Shrinking before growing =
in
read_fault_batch_resize(), or calling SKIP() on EPERM as in pipe_fault.c,
would avoid false failures.

[ ... ]

> +static int mount_fuse_dev(char *dir)
> +{
> +	char opts[128];
> +	int dev;
> +
> +	if (!mkdtemp(dir))
> +		return -1;
> +	dev =3D open("/dev/fuse", O_RDWR | O_CLOEXEC);
> +	if (dev < 0)
> +		return -1;
> +	snprintf(opts, sizeof(opts), "fd=3D%d,rootmode=3D40000,user_id=3D%d,gro=
up_id=3D%d",
> +		 dev, getuid(), getgid());
> +	if (mount("pipe_fuse", dir, "fuse.pipe_fuse", MS_NOSUID | MS_NODEV, opt=
s)) {
> +		close(dev);
> +		return -1;
> +	}
> +	return dev;
> +}

[Severity: Low]
Does mount_fuse_dev() leak the temporary directory created by mkdtemp(dir)
when open("/dev/fuse") or mount() fails?

Both error returns omit rmdir(dir), leaving empty /tmp/pipe-fuse-dev-*
directories behind.

[ ... ]

> +	dev =3D mount_fuse_dev(dir);
> +	ASSERT_GE(dev, 0);

[ ... ]

> +	umount2(dir, MNT_DETACH);
> +	close(dev);
> +	rmdir(dir);

[Severity: Low]
Can assertion failures in dev_splice_waits(), dev_splice_nonblock(), and
dev_splice_uring() leak the /tmp/pipe-fuse-dev-* directory?

Because umount2(), close(), and rmdir(dir) run only at the end of each test
body rather than in FIXTURE_TEARDOWN(fuse), any failing ASSERT after
mount_fuse_dev() exits early without removing dir.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D79
