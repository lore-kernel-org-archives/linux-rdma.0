Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624358;
	b=fj8yv5UlAHFIkdIA9lHysP8x1CzbgGq/Ea0YE0h4ZGNHWMgJsE2tl3P4SxGvHPFJ701o
	 CN+KVejinxCVaLao7sGarVXTjyrXHstCmlko7G4lPAbKD/y+rtITR9nRBLz4rcTIJ6sVK
	 VLp4tSSo7cT/DXNm8Zj+U+fOZyXUqNtlL6+HSCZuJFGTnrG84sHnNbcrJ4kaazGshAb6W
	 CPtIBgpOFMTKIPKo0btL7VLqzLlqVpMj5GT0opKy8/4agb0qXgG1jAa2AaPww9ag+YntY
	 M2ylykDigF3z9B/c5/W6pBmIIpdeGOV23fXjMsb0RLLQ+q+kihhj3asNubVhZycbI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X8dH0FCYnQFPYUVxY5JfoIXrCEiSln9inLAsUoEUGH0=;
	b=VeL67xi/Z84Ck+oAgsiPlTIlsAe0RFJFKwWg7F0U9kRLm2+CT7WR7xaav1KmL/qJB11L
	 RSLU99mZS0pNm6YnB7K5r9IQydJYwJJRo1SKdxgSNqwwlmTrKLlrEK56QVYB9aT6/JMi2
	 fLVRBP/AZOUxK09ycC/qle2THjIisiqRnvyijWIyLySsK4KKvquUw4CqC/2G/GMzBqVGX
	 MOVKFjlkd/0VkMrBEeh9IvRTDvRkqCaYWd2QOa8BgRrficVgkdhLxjRLi0UCuTlzMZCR0
	 r67Fjd3vJ9F2JB8uEZRz01sNAp/s6JkoUzMVvpMkXn0vkqITxLHC6a0FCLtsILjPqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msr5Ol++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC48606A32D;
	Fri, 18 Dec 2026 20:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msr5Ol++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9852E1F000DC;
	Fri, 18 Dec 2026 20:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624358;
	bh=X8dH0FCYnQFPYUVxY5JfoIXrCEiSln9inLAsUoEUGH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Msr5Ol++pcBJnaLPWqcKKDJMhG47xSbe82gLcYIR4kJMhMgzgOgZEH9ifvhybb3Am
	 HQ2M2KEPp3N/Vte1SCdKrOfbjpJCZAlKJqqWuhlS0QtqZ4ffZNC0szm2JdqI2qtkf+
	 T6YIgJy+vikEJhP6xTRjmuYVIz5HA7Mv5etWbJA34brUOLrgmXRC+7R9bI5MhwZ8HS
	 +bqnYaQ0ZdI0ZKnqP8OxQYl4mX5qdQMuiiLmxWEwJ4INLayeGpGOWfC4x44+9mnQUn
	 Y+HULBPd/zhAVHlnVUHOontUhSXQxZaN+besEMpHBC7qohoHC0HC03HSJ3CQWcyF6H
	 ZZ1lzI3peeZJg==
Message-ID: <sashiko-outbox-278612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 76/83] selftests/pipe: test using a pipe while a
 splice() waits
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-76-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-76-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:05:57 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] selftests/pipe: F_SETPIPE_SZ doubling fails with EPERM on 64K
  kernels
- [Medium] selftests/pipe: RWF_NOWAIT tests run on O_NONBLOCK pipe
  descriptors
- [Medium] selftests/pipe: pipe_util.h helpers added after splice_sink.c
  uses them
- [Medium] selftests/pipe: freeze_task() fails with EBUSY in cgroupns
  and leaks cgroup
- [Medium] selftests/pipe: wasted FIXTURE_SETUP() sleeps risk 45s
  kselftest timeout
- [Low] selftests/pipe: memfd_create() ENOSYS fails tests instead of
  skipping
- [Low] selftests/pipe: short write tests hardcode splice_read_slots()
  reserve
- [Low] selftests/pipe: FIXTURE_TEARDOWN(users) kills reaped
  self->holder PID
- [Low] selftests/pipe: short_fill() leaks 5-page mmap() mapping on
  every return
- [Low] selftests/pipe: orphaned SOCK_DGRAM splicer child and fd leaks
  on abort
--

commit db55c3f8c3dc5d8b5e4a17d17f5a786b15381370
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test using a pipe while a splice() waits

This commit adds the pipe_splice_users selftest to verify that pipes remain
usable while a splice() or sendfile() waits on its source or sink, and moves
shared test helpers into pipe_util.h.

> diff --git a/tools/testing/selftests/pipe/pipe_splice_users.c b/tools/tes=
ting/selftests/pipe/pipe_splice_users.c
> new file mode 100644
> index 0000000000000..0912040b31e47
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_splice_users.c

[ ... ]

> +	if (variant->drains) {
> +		/* Something to drain and a sink that doesn't take it. */
> +		memset(page, 'd', sizeof(page));
> +		ASSERT_EQ(write(self->wr, page, sizeof(page)), sizeof(page));
> +		fill_fd(sv[0]);
> +	}

[ ... ]

> +	ASSERT_EQ(wait_parked(self->holder, ready[0]), 0);
> +	close(ready[0]);
> +}

[Severity: Medium]
Can running FIXTURE_SETUP(users) unconditionally for all 192 fixture
invocations push pipe_splice_users past the 45-second default kselftest
timeout?

All 16 reserved_* tests create their own splicer pipe and never use self,
and 42 of the 64 draining invocations immediately call SKIP().  Every setup
still forks a holder, sleeps at least 20 ms in wait_parked(), and runs
fill_fd() (100-150+ ms) on draining variants, adding over 25 seconds of
sleep floor before forks, cgroup freeze cycles, or debug-kernel overhead.
Because tools/testing/selftests/pipe/ has no settings file, runner.sh
enforces kselftest_default_timeout=3D45.  Moving the self-independent
reserved_* tests to a lightweight non-draining fixture and adding a
settings file would avoid spurious timeouts.

> +FIXTURE_TEARDOWN(users)
> +{
> +	kill(self->holder, SIGKILL);
> +	waitpid(self->holder, NULL, 0);
> +	close(self->rd);
> +	close(self->wr);
> +	close(self->src);
> +	close(self->peer);
> +}

[Severity: Low]
Can FIXTURE_TEARDOWN(users) send SIGKILL to a recycled PID?

Six tests (resumes, room_made_later, room_never_made, reader_gone,
claim_sigio_poll, and claim_sigio_unseen) reap self->holder via waitpid()
or wait_exit() without clearing self->holder to 0.  If that PID is reused
before teardown runs, kill(self->holder, SIGKILL) will kill an unrelated
process, which is hazardous when running as root.  Clearing self->holder
after reaping and guarding kill()/waitpid() with if (self->holder > 0), as
stop_splicer() already does, avoids this.

[ ... ]

> +static int op_read_nowait(void *p)
> +{
> +	struct op_arg *arg =3D p;
> +	struct iovec iov;
> +	char c;
> +
> +	iov.iov_base =3D &c;
> +	iov.iov_len =3D 1;
> +	if (preadv2(arg->rd, &iov, 1, -1, RWF_NOWAIT) !=3D -1 || errno !=3D EAG=
AIN)
> +		return 1;
> +	return 0;
> +}

[Severity: Medium]
Do op_read_nowait(), op_write_nowait(), and reserved_room() actually
exercise RWF_NOWAIT when the pipe descriptors already have O_NONBLOCK set?

Both FIXTURE_SETUP(users) and splicer_pipe() create the pipes with
pipe2(..., O_NONBLOCK), and anon_pipe_read()/anon_pipe_write() check
(filp->f_flags & O_NONBLOCK) || (iocb->ki_flags & IOCB_NOWAIT).  Because
O_NONBLOCK short-circuits the check, these tests would still pass even if
IOCB_NOWAIT handling were broken; clearing O_NONBLOCK or opening a
blocking descriptor would test RWF_NOWAIT independently.

[ ... ]

> +	size =3D fcntl(self->wr, F_GETPIPE_SZ);
> +	ASSERT_GT(size, 0);
> +	ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, 2 * size), 2 * size);

[Severity: Medium]
Will doubling the default pipe size here (and in reserved_resize and
freezable) fail with EPERM on 64 KiB page-size kernels when run without
CAP_SYS_RESOURCE?

A default 16-slot pipe on a 64 KiB page-size architecture is already 1 MiB,
which equals the default fs.pipe-max-size.  Growing it to 2 MiB then hits
the pipe_max_size check in pipe_set_size() and returns -EPERM for
unprivileged runners.  Shrinking the pipe before testing growth, or
capping the growth to pipe-max-size, would keep these tests passing on
64 KiB kernels.

[ ... ]

> +	sp->pid =3D fork();
> +	if (sp->pid < 0)
> +		return -1;
> +	if (!sp->pid) {
> +		int out =3D open(sp->wr_path, O_WRONLY);
> +
> +		if (out < 0)
> +			_exit(EXIT_OTHER);
> +		catch_sigusr1();
> +		close(sp->rd);
> +		close(sp->wr);
> +		close(sp->peer);
> +		if (!is_sendfile)
> +			_exit(exit_code(splice(sp->src, NULL, out, NULL, len, flags)));
> +		if (flags & SPLICE_F_NONBLOCK)
> +			fcntl(out, F_SETFL, O_NONBLOCK);
> +		_exit(exit_code(sendfile(out, sp->src, NULL, len)));
> +	}
> +	return parks ? wait_asleep(sp->pid) : 0;
> +}

[Severity: Low]
Does start_splicer() leak sp->src and sp->peer if fork() fails, and leave
sp->pid running if wait_asleep() fails?

In addition, if an assertion aborts FIXTURE_SETUP(users) at wait_parked()
or aborts any reserved_* test, the kselftest harness does not run teardown
or kill the process group on SIGABRT.  For HOLDER_SPLICE_FROM_DGRAM,
closing the peer socket when the test exits does not wake a blocked
AF_UNIX SOCK_DGRAM reader in unix_release_sock(), leaving the orphaned
child stuck in splice() indefinitely unless PR_SET_PDEATHSIG is set.

[ ... ]

> +TEST(fill_tells_nobody)
> +{
> +	struct epoll_event ev =3D { .events =3D EPOLLOUT | EPOLLET };
> +	char page[page_size];
> +	int p[2], file, ep, i;
> +	loff_t off;
> +	off_t pos;
> +
> +	file =3D memfd_create("pipe_splice_users", 0);
> +	ASSERT_GE(file, 0);

[Severity: Low]
Should fill_tells_nobody(), short_fill(), and own_setup() skip when
memfd_create() fails with ENOSYS?

On kernels built without CONFIG_MEMFD_CREATE, these callers currently fail
with ASSERT_GE/ASSERT_EQ instead of calling SKIP() with a reason.  In this
patch, tools/testing/selftests/pipe/config also omits CONFIG_USERFAULTFD=3Dy
and CONFIG_TMPFS=3Dy, though later commits "selftests/pipe: test page faults
on the memory used for pipe I/O" and "selftests/pipe: test data integrity
with concurrent users" add them.

[ ... ]

> +	/* Use whole pages. vmsplice() needs a slot for each one it touches. */
> +	pages =3D mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANO=
NYMOUS, -1, 0);
> +	if (pages =3D=3D MAP_FAILED)
> +		return -1;

[ ... ]

> +	if (p[0] >=3D 0) {
> +		close(p[0]);
> +		close(p[1]);
> +	}
> +	return n;
> +}

[Severity: Low]
Does short_fill() leak the 5-page mmap() mapping on every return?

Calling munmap(pages, len) before returning avoids leaking 25 pages across
the 5-iteration loops in reserved_end_tells_short and
reserved_read_tells_short, and is safe for SHORT_VMSPLICE because
vmsplice() holds page references in the pipe buffers.

[ ... ]

> +		ASSERT_EQ(short_fill(how, &sp), 2 * page_size) {
> +			TH_LOG("way %d", how);
> +		}

[Severity: Low]
Does asserting an exact 2 * page_size return here (and in
reserved_read_tells_short) couple the test to the current internal
heuristic in splice_read_slots()?

short_setup() leaves 5 slots free and splices 1 page from a socket or PTY,
so expecting 2 pages relies on splice_read_slots() reserving 3 slots
(including an unaligned-offset slot and a /dev/fuse header slot).  Checking
that short_fill() returns a strictly short count (greater than 0 and less
than 5 * page_size) would test the observable contract without breaking if
splice_read_slots() is tightened later.

> diff --git a/tools/testing/selftests/pipe/pipe_util.h b/tools/testing/sel=
ftests/pipe/pipe_util.h
> index 99f55274c4258..f64caf05de953 100644
> --- a/tools/testing/selftests/pipe/pipe_util.h
> +++ b/tools/testing/selftests/pipe/pipe_util.h

[ ... ]

> +/* Wait for @pid to exit. Returns its exit status or -1 if it takes too =
long. */
> +static inline int wait_exit(pid_t pid)
> +{
> +	long long end =3D now_ms() + TASK_WAIT_MS;
> +	int status;
> +
> +	while (now_ms() < end) {
> +		if (waitpid(pid, &status, WNOHANG) =3D=3D pid)
> +			return WIFEXITED(status) ? WEXITSTATUS(status) : -2;
> +		usleep(1000);
> +	}
> +	return -1;
> +}

[Severity: Medium]
Does adding wait_exit(), nr_signals, and count_signal() in this commit
leave the preceding commit unbuildable?

Commit "selftests/splice: test splice() out of a pipe, tee() and
vmsplice()" adds tools/testing/selftests/splice/splice_sink.c, which
already calls wait_exit() and uses nr_signals and count_signal() from
pipe_util.h.  Moving those three definitions into that preceding commit
would keep the series bisectable.

[ ... ]

> +	snprintf(dir, sizeof(dir), "%s/pipe-%d", root, getpid());
> +	if (mkdir(dir, 0755))
> +		goto out_umount;

[ ... ]

> +out_move:
> +	snprintf(buf, sizeof(buf), "%d", pid);
> +	snprintf(path, sizeof(path), "%s/cgroup.procs", root);
> +	write_file(path, buf);
> +out_rmcg:
> +	rmdir(dir);

[Severity: Medium]
Can freeze_task() fail to move pid back out and leak the cgroup directory
when run inside a cgroup namespace with domain controllers enabled?

In a non-root cgroup namespace with subtree_control set, writing pid to
root/cgroup.procs hits the no-internal-process constraint in
cgroup_migrate_vet_dst() and fails with -EBUSY, so rmdir(dir) also fails.
In TEST_F(users, freezable), the second freeze_task() call from the same
process then fails mkdir(dir, 0755) with EEXIST because dir reuses the
fixed pipe-<getpid()> name.  Saving and restoring pid's original cgroup
from /proc/<pid>/cgroup would avoid both the leak and the EEXIST failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D76
