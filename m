Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624166;
	b=EUjzQGwkbDWP9BgSH3UNBQ8n1gPPSXyev7Je6O095gRhVk3wJJxG1lPOdEy8w75y7lKX
	 6e6hMBAM0h7E6Rk6dVv37fXTk0iX6csZKvG1XY9pm9RRnzg3OUwEQd7sOj8fNKlpkQRHW
	 1P5AGc5VixXJJA/TliJNIYbyWdw/zuXJRcqszpmwiA4hApKTA2/uh6RPjW0VOoKPXc4sZ
	 /OSwPwulS6yVtCIXSM/tBCjHtxrDTi+JLMNBVBpwDTvq833JYEJWpZmXucgSySOcQlAhB
	 BhwUDvQ1rhyrJyaJ3ZwSjVRwZyXHrfioJDnHaTwSCP9GITFR34fTHA08Uu79G6JLEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=shEBAkZu2ztaVcMu5XSNv5tPiyJC0u+fiVW7cRp3v8U=;
	b=KuqQipQlpGH4I44Tilb9GXOji0tq9yxyBdczxTgp4lckAQr5oMIPn+aYCEaDNepwsCrj
	 lunCV+yb9KcqRlL2H64F6V52aq9NyYw/GYmJV/Sl4o9O9DuuluVJw6dZSOqLU8S+ns8vf
	 KBHBy08MyfGrnrGduNt+CqbvM0REuPhWKg7e+gy4iTdLJw+4yKsQYSs5mI+kd5nAsQSHM
	 U0WGYFxlqp9cI0AfuUfnRxa4sKRMpOaEuTO3CZ4rKHbekoF/PKbC0hBzxbktQDqZlA8WL
	 K1ak6NpQenbSE9RfBDcXDw/PO275kjnVjknbHJVvkbtkt+jbXyORL6x7bIbGiwDeK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwCseBPd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7867606A32D;
	Fri, 18 Dec 2026 20:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwCseBPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF741F000D9;
	Fri, 18 Dec 2026 20:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624165;
	bh=shEBAkZu2ztaVcMu5XSNv5tPiyJC0u+fiVW7cRp3v8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kwCseBPdXspDZcuwkHbiC9B3UBzZscdgxRJt7UqweLgxUG3uN9dQH4E++MxYOOepx
	 SEFUC31RbfqT/i6vD2IcnN3hA1VQ3PXDTQvcu1y+4pGbUe2OS19fAjmhQ+T1Md8xqJ
	 GH8mWRfrnvVb5q5O9NrN2ulEze1WlabYcjEJLKVPzxdxYhZ7/PYZNvdcxzwrpjPLLG
	 leslkTzTI1Cgbq1ifmlvNLsA2xBR8jZyfalzqnYM1OUrKISPIp9bCDi/4h/bDS1dIv
	 Q4KDvlYEe6ySkcNcMQ7cndsIzfjrnFE6kkBFUDS8uZgl0hZWDCsJCaeg3brJjgFYMM
	 N8YGlwFDgNwOw==
Message-ID: <sashiko-outbox-278607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 74/83] selftests/splice: test splice() from a file
 into a pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:02:44 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] selftests/splice: predictable /tmp paths allow symlink
  clobbering as root
- [Low] selftests/splice: missing -lutil in Makefile for openpty() in
  splice_file
- [Low] selftests/splice: missing SKIP for optional PTY, inotify, and
  pipe resize
- [Low] selftests/splice: fixed 4 MiB FILE_SIZE breaks on 256 KiB page
  kernels
- [Low] selftests/splice: open-coded O_NONBLOCK fcntl instead of
  set_nonblock()
- [Low] selftests/splice: unaligned char buffer cast to struct
  inotify_event *
- [Low] selftests/splice: blocking FIFO O_WRONLY open before checking rd
  in fsnotify
- [Low] selftests/splice: leak global failslab ignore-gfp-wait on ASSERT
  in no_memory
- [Low] selftests/splice: leak /tmp FIFO file on ASSERT failure in
  fsnotify
- [Low] selftests/splice: leak /tmp backing file when FIXTURE_SETUP()
  fails
- [Low] selftests/splice: one-shot setitimer() race hangs tty_signal()
- [Low] selftests/splice: leak and race on global failslab knob in
  no_memory()
--

commit 5abb2f22b9c244dc01d4ffd1bbb2e31d071a123a
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() from a file into a pipe

This patch adds a new splice_file kselftest covering splice() and sendfile()
from regular files, /dev/zero, and ptys into pipes, including offsets, pipe
capacity limits, fsnotify events, and slab allocation fault injection.

> diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/self=
tests/splice/Makefile
> index b835c92879229..5012a33030b25 100644
> --- a/tools/testing/selftests/splice/Makefile
> +++ b/tools/testing/selftests/splice/Makefile
> @@ -2,7 +2,7 @@
>  CFLAGS +=3D -O2 -Wall -pthread $(KHDR_INCLUDES)
> =20
>  TEST_PROGS :=3D default_file_splice_read.sh short_splice_read.sh
> -TEST_GEN_PROGS :=3D splice_socket
> +TEST_GEN_PROGS :=3D splice_file splice_socket

[Severity: Low]
Should LDLIBS include -lutil for splice_file?

splice_file.c calls openpty() in TEST_F(file, tty) and TEST_F(file,
tty_signal), which lives in libutil on glibc < 2.34 and fails to link
without -lutil on those toolchains.

> diff --git a/tools/testing/selftests/splice/splice_file.c b/tools/testing=
/selftests/splice/splice_file.c
> new file mode 100644
> index 0000000000000..d20e6c15ee225
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_file.c

[ ... ]

> +#define FILE_SIZE	(4 << 20)

[Severity: Low]
Does hardcoding FILE_SIZE to 4 MiB break on 256 KiB page kernels?

A default 16-page pipe is 4 MiB under CONFIG_PAGE_SIZE_256KB, which trips
ASSERT_LT(self->pipe_size, FILE_SIZE) in FIXTURE_SETUP(file) for every test
case.  TEST_F(file, fill) and TEST_F(file, no_memory) also compute target
pipe sizes (4 * self->pipe_size and 32 * page) that exceed 4 MiB; sizing the
backing file dynamically from self->pipe_size and self->page_size would
avoid this.

[ ... ]

> +	snprintf(self->path, sizeof(self->path), "/tmp/splice_file.%d", getpid(=
));
> +	self->fd =3D open(self->path, O_RDWR | O_CREAT | O_TRUNC, 0600);
> +	ASSERT_GE(self->fd, 0);
> +	ASSERT_EQ(write(self->fd, self->buf, FILE_SIZE), FILE_SIZE);

[Severity: Medium]
Can a local user pre-create /tmp/splice_file.<pid> as a symlink to clobber
an arbitrary file when this test runs as root?

open() uses O_CREAT | O_TRUNC without O_EXCL or O_NOFOLLOW on a predictable
PID-based path in world-writable /tmp, and upstream kernels default
fs.protected_symlinks to 0.  TEST_F(file, fsnotify) also creates a
predictable /tmp/splice_file.fifo.<pid>; creating temporary files inside a
private 0700 mkdtemp() directory or with mkstemp() avoids both.

> +	ASSERT_EQ(lseek(self->fd, 0, SEEK_SET), 0);
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	self->pipe_size =3D fcntl(self->pipe[1], F_GETPIPE_SZ);
> +	ASSERT_GT(self->pipe_size, 0);
> +	ASSERT_LT(self->pipe_size, FILE_SIZE);
> +	self->page_size =3D sysconf(_SC_PAGESIZE);
> +	self->junk =3D calloc(1, self->page_size);
> +	ASSERT_NE(self->junk, NULL);

[Severity: Low]
Does an assertion failure here leak /tmp/splice_file.<pid> on disk?

kselftest_harness.h keeps *_metadata->no_teardown set until
FIXTURE_SETUP(file) returns normally, so if write() or any later ASSERT_*
in setup fails, FIXTURE_TEARDOWN(file) does not run and self->path is never
unlinked.

[ ... ]

> +	fcntl(self->pipe[1], F_SETFL, fcntl(self->pipe[1], F_GETFL) | O_NONBLOC=
K);

[Severity: Low]
Can this use set_nonblock() from ../pipe/pipe_util.h, which splice_file.c
already includes?  The same open-coded fcntl() call also appears in
TEST_F(file, tty).

[ ... ]

> +TEST_F(file, fsnotify)
> +{
> +	char fifo[PATH_MAX], ev[4096];
> +	struct inotify_event *event;
> +	int ino, rd, wr, mask =3D 0;
> +	ssize_t n, pos;
> +
> +	snprintf(fifo, sizeof(fifo), "/tmp/splice_file.fifo.%d", getpid());
> +	ASSERT_EQ(mkfifo(fifo, 0600), 0);

[Severity: Low]
Does an assertion failure in TEST_F(file, fsnotify) leak
/tmp/splice_file.fifo.<pid>?

Because fifo is a stack-local path unknown to FIXTURE_TEARDOWN(file), any
failing ASSERT_* before unlink(fifo) aborts via __bail() and leaves the
FIFO behind in /tmp.

> +	rd =3D open(fifo, O_RDONLY | O_NONBLOCK);
> +	wr =3D open(fifo, O_WRONLY);
> +	ASSERT_GE(rd, 0);
> +	ASSERT_GE(wr, 0);

[Severity: Low]
Can open(fifo, O_WRONLY) hang indefinitely if opening rd fails?

Without O_NONBLOCK and with no open reader, fifo_open() blocks in
wait_for_partner() until the harness timeout kills the test.  Moving
ASSERT_GE(rd, 0) before opening wr avoids the hang.

[ ... ]

> +	for (pos =3D 0; pos < n; pos +=3D sizeof(*event) + event->len) {
> +		event =3D (void *)(ev + pos);
> +		mask |=3D event->mask;
> +	}

[Severity: Low]
Is casting the char array ev to struct inotify_event * safe on
strict-alignment architectures or under UBSan?

ev only has 1-byte alignment, whereas struct inotify_event contains 32-bit
fields.  Aligning ev to __alignof__(struct inotify_event) matches the
inotify(7) requirement.

[ ... ]

> +TEST_F(file, tty)
> +{
> +	int master, slave;
> +	char in[16];
> +
> +	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);

[Severity: Low]
Should this call SKIP() with a reason instead of ASSERT_EQ() when openpty()
fails due to missing CONFIG_UNIX98_PTYS or /dev/pts?

The same applies to openpty() in TEST_F(file, tty_signal).  Similarly,
TEST_F(file, fsnotify) asserts on inotify_init1() instead of skipping on
ENOSYS (and tools/testing/selftests/splice/config omits
CONFIG_INOTIFY_USER=3Dy), and TEST_F(file, no_memory) asserts on F_SETPIPE_=
SZ
instead of restoring FAILSLAB_GFP_WAIT and skipping as TEST_F(file, fill)
does (which triggers on 64 KiB page kernels where 32 * page exceeds the
default 1 MiB pipe_max_size without CAP_SYS_RESOURCE).

[ ... ]

> +TEST_F(file, tty_signal)
> +{
> +	struct itimerval it =3D { .it_value.tv_usec =3D 100000 };
> +	struct sigaction sa =3D { .sa_handler =3D sigalrm };
> +	int master, slave;
> +
> +	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);
> +	ASSERT_EQ(sigaction(SIGALRM, &sa, NULL), 0);
> +	ASSERT_EQ(setitimer(ITIMER_REAL, &it, NULL), 0);
> +	ASSERT_EQ(splice(slave, NULL, self->pipe[1], NULL, 4096, 0), -1);

[Severity: Low]
Can a scheduling delay between setitimer() and splice() lose the one-shot
SIGALRM and hang TEST_F(file, tty_signal)?

TEST_F(file, tty_signal)
  setitimer(ITIMER_REAL, ...)
  <preempted for >=3D 100 ms>
  <SIGALRM>
    sigalrm()
  splice(slave, ...)              <-- blocks indefinitely

Because it_interval is zero and sigalrm() is a no-op, an early timer
expiration leaves splice() waiting forever until the harness timeout kills
the test.  Setting a repeating it_interval and disarming the timer after
splice() returns would avoid this race.

[ ... ]

> +	/* Fault injection ignores allocations that may sleep by default. */
> +	if (knob(FAILSLAB_GFP_WAIT, &old, "N"))
> +		SKIP(return, "no fault injection for allocations");

[Severity: Low]
Can concurrent fault-injection tests race on the global
/sys/kernel/debug/failslab/ignore-gfp-wait knob?

Task A                            Task B
knob(FAILSLAB_GFP_WAIT, &old, "N")
  reads old =3D 'Y', writes 'N'
                                        knob(FAILSLAB_GFP_WAIT, &old, "N")
                                          reads old =3D 'N', writes 'N'
knob(FAILSLAB_GFP_WAIT, NULL, &old)
  restores 'Y' mid-test
                                        knob(FAILSLAB_GFP_WAIT, NULL, &old)
                                          writes 'N'  <-- stuck disabled

failslab.ignore_gfp_reclaim is a single system-wide boolean in
mm/failslab.c, so unsynchronized read-modify-write across parallel runs can
restore it mid-test or leave it stuck at N afterward.

[ ... ]

> +	/* The task has spliced before, into a pipe of the usual size. */
> +	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, page, 0), page);
> +	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, page), 0);
> +	ASSERT_EQ(fcntl(self->pipe[1], F_SETPIPE_SZ, big), big);
> +
> +	/* The next allocation of this task fails. */
> +	ASSERT_EQ(pwrite(nth, "1", 1, 0), 1);

[Severity: Low]
Does a failure in any of these ASSERT_EQ() calls leave global
failslab/ignore-gfp-wait set to N?

On failure, __bail() runs FIXTURE_TEARDOWN(file) and aborts without
reaching knob(FAILSLAB_GFP_WAIT, NULL, &old), permanently mutating global
failslab state for later tests.  Performing the splice and F_SETPIPE_SZ
setup before toggling FAILSLAB_GFP_WAIT and restoring the knob on failure
avoids leaking it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D74
