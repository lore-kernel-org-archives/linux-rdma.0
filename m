Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624454;
	b=iPcwC3IgQAVA/blXAoZhFomf4uXzpOL0CqiXz0oUNTIpXoV6w9yru7OjKZYyXXZRdpCg
	 Op0dkm0qFZJvtlIfTU1oqC1NrO0tdq0EYz5B6CTeDJry2beSiQV6wJCMYBRJ8FCoeH87J
	 kyFfNXKIwd6UT11Dv3wvcixiNBkEL0eKifLlljHbgMHy4O+0RFWkV0qFiJLXho7n3DXEW
	 LBCrEFyyKgIbHMKTVnFC35P5L1SBrxqRhP60COzJQcO98vqBG0brhdSQqCvN2lBPKO//+
	 9Zq8BJ4tnKx44mZCWshqG7GoWZBtJSZUBJVln0wSMJJZWqVDdhSMy/eHcjM9uMm9zuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Pf+U1qr9bhl/C1hEvZdvuH0zyFfVTLWFY7xZ0CfXGI=;
	b=NFxSM4EGs4j41q0bLwrzuagYtHc7O8x8Kyu1ILY41a8VCzE2RVCpVThb8uhcsJJirnuW
	 7OarSkzdv1hu+g5m2sd6VHRgLcAPhRg1mOgi88gkBMT5FVX5uVnWAqLKSYAx9OlhjJusE
	 vjz/kma6xT1IroQIMkVlGp3ZZi+2dmx/KHyxiYYK3SxFI49rdmPqBCmw0wlkV5SvNQxmb
	 +siDqdujhK1oq/UkVgxnVPVI1BUP+NDEXtL67egfd4l+pp2/1E3METfm9LdzYKKVL0lI0
	 ue1aR9Ih6ltnQ2OmPAhYHX3g6rSrHu0mCz+M5M0A2mNP9GnQsC+xZzl8g53RxCm6H4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2AMldeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0676606A332;
	Fri, 18 Dec 2026 20:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2AMldeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07461F000DB;
	Fri, 18 Dec 2026 20:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624454;
	bh=8Pf+U1qr9bhl/C1hEvZdvuH0zyFfVTLWFY7xZ0CfXGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N2AMldeqGsfJAWh2VFIPRF04jo/8HVBrpR3Agdsc2O4yrVG9y3Fhnp3ukpImTg42Q
	 I3ZrycO1oEItcjpeDZS+gB8VIhDuaIvsfbWmkc0jSU98j6gQpDyvBQ2gqHjlTpnmN0
	 g9VM4lpeo7pbVPGLrOWw8w5d9A6uGgzXe/rxIa1TBGVmAVKwcbFFNUOS6bgUMjOLw6
	 +quK7hqicvuNBoPkXoJ9jZxq5STu+sBII9osMbFjq9nS1yesHOHMcKsqXY632o1Lde
	 aoSvTCw8uWViyBpzOO8K2AxvuAt+IDrejYXkY0d1d4TIMyM8oU859nCb1teNEniWbr
	 KQVP3wU0W6UcA==
Message-ID: <sashiko-outbox-278619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 77/83] selftests/pipe: test page faults on the
 memory used for pipe I/O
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-77-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-77-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:07:33 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/pipe: hardcoded NR_UPDATES fails watch_queue_loss()
  on >4K pages
- [Medium] selftests/pipe: unguarded F_SETPIPE_SZ fails unprivileged on
  64 KiB pages
- [Medium] selftests/pipe: SKIP() masks failure in
  read_waiter_loses_tail_once()
- [Medium] selftests/pipe: uffd race in write_faults_wake_reader() &
  write_merge_whole()
- [Low] selftests/pipe: watch_queue_loss() fails without
  CONFIG_KEY_NOTIFICATIONS
- [Low] selftests/pipe: duplicate wait_sigio() as got_sigio() in
  pipe_fault.c
- [Low] selftests/pipe: blocking userfaultfd defeats poll() timeout in
  pipe_fault.c
- [Low] selftests/pipe: stack test fails on STACK_GROWSUP and narrow
  stack gaps
- [Low] selftests/pipe: forked children can deadlock as orphans on
  ASSERT failure
--

commit 8569f1bdb0f7a0d7df7cc2affce8e744dad1b2a0
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test page faults on the memory used for pipe I/O

Add a new pipe_fault selftest covering read(), write(), and vmsplice()
on pipes with unfaulted, unmapped, read-only, or userfaultfd-stalled
user memory, along with packet pipes and watch queues.

> diff --git a/tools/testing/selftests/pipe/pipe_fault.c b/tools/testing/se=
lftests/pipe/pipe_fault.c
> new file mode 100644
> index 0000000000000..22d02e73327c6
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_fault.c

[ ... ]

> +	for (i =3D 0; i < 4; i++) {
> +		size =3D i < 2 ? def : 4 * def;
> +		ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, size), size);

[Severity: Medium]
Can this F_SETPIPE_SZ call fail with EPERM when run unprivileged on
kernels with 64 KiB pages?

On 64 KiB page systems the default pipe size is 1 MiB, which equals the
default fs.pipe-max-size limit in pipe_set_size(), so growing the pipe
to 4 * def (4 MiB) requires CAP_SYS_RESOURCE.  write_fresh_big() has the
same unguarded F_SETPIPE_SZ of 64 * page_size.  Skipping on failure, as
read_batches_let_waiters_sleep() already does, would avoid breaking
unprivileged test runs on 64 KiB page targets.

[ ... ]

> +	ASSERT_EQ(wait_asleep(pid), 0);
> +
> +	ASSERT_EQ(kill(pid, SIGKILL), 0);

[Severity: Low]
If wait_asleep(pid) fails here, does the forked child remain alive and
blocked forever on its own unresolved userfaultfd?

A failed ASSERT_* aborts the test process with SIGABRT, and
__wait_for_test() in kselftest_harness.h only kills the process group on
timeout, so kill(pid, SIGKILL) is never reached.  The forked children in
read_full_pipe() and read_signal_behind_fault() can similarly deadlock
as orphans on parent assertion failures because they keep self->rd and
self->wr open respectively.

[ ... ]

> +	uffd =3D syscall(SYS_userfaultfd, O_CLOEXEC);
> +	if (uffd < 0 || ioctl(uffd, UFFDIO_API, &api))
> +		SKIP(return, "no userfaultfd");

[ ... ]

> +	ASSERT_EQ(pthread_create(&writer, NULL, vmsplice_thread, &call), 0);
> +	pfd.fd =3D uffd;
> +	ASSERT_EQ(poll(&pfd, 1, 10000), 1);
> +	ASSERT_EQ(read(uffd, &msg, sizeof(msg)), sizeof(msg));

[Severity: Low]
Does opening uffd without O_NONBLOCK defeat the 10-second poll() timeout
here?

userfaultfd_poll() returns EPOLLERR immediately whenever O_NONBLOCK is
not set, and pfd.revents is not checked for POLLIN, so poll() returns 1
right away and falls into an unbounded blocking read().  stall_range()
and release_fault() have the same issue across their callers; adding
O_NONBLOCK to stall_range() would also require read_signal_behind_fault()
to poll before calling read(uffd, ...).

[ ... ]

> +	ASSERT_EQ(pthread_create(&writer, NULL, write_thread, &call), 0);
> +
> +	/*
> +	 * The reader empties the pipe and sleeps. A kernel that takes the
> +	 * fault with the pipe locked keeps it out until the write is done.
> +	 */
> +	drain.want =3D (slots + 1) * page_size;
> +	ASSERT_EQ(pthread_create(&reader, NULL, drain_thread, &drain), 0);

[Severity: Medium]
Can reader drain the pipe before writer enters anon_pipe_write(),
allowing this test to pass without exercising the two-iteration wakeup
path?

Nothing waits for writer to hit its first userfaultfd fault before
spawning reader:

writer                            reader
                                  drain_thread()
                                    read() empties slots - 1 pages
anon_pipe_write()
  anon_pipe_write_reserve()
    pipe_free_slots() >=3D 2        <-- reserves both pages in one batch

Both pages are then faulted and committed together and reader is woken
once, so regressions in multi-iteration write wakeups go undetected.
write_merge_whole() has a similar race with its fixed 100 ms usleep():
if reader drains the pipe first, anon_pipe_write() sees an empty pipe
and skips the merge-with-fault path while still passing.  Polling uffd
for POLLIN before starting reader, as write_room_kept() does, avoids
both races.

[ ... ]

> +static bool got_sigio(int ms)
> +{
> +	struct timespec ts =3D {
> +		.tv_sec =3D ms / 1000,
> +		.tv_nsec =3D (ms % 1000) * 1000000L,
> +	};
> +	sigset_t set;
> +
> +	sigemptyset(&set);
> +	sigaddset(&set, SIGIO);
> +	return sigtimedwait(&set, NULL, &ts) =3D=3D SIGIO;
> +}

[Severity: Low]
Can this reuse wait_sigio() from pipe_util.h instead of duplicating the
sigtimedwait() logic?

[ ... ]

> +	EXPECT_EQ(row[0].buf[0], 'a');
> +	if (row[1].buf[0] !=3D 'b')
> +		SKIP(return, "the waiter got to the tail first");

[Severity: Medium]
Can SKIP() here mask a real failure from EXPECT_EQ(row[0].buf[0], 'a')?

If waiter erroneously consumes page 'a' so row[0] gets 'b' and row[1]
gets 'c', EXPECT_EQ() records KSFT_FAIL and continues, and SKIP() then
unconditionally overwrites _metadata->exit_code with KSFT_SKIP.  Using
ASSERT_EQ(row[0].buf[0], 'a') would preserve the failure.

[ ... ]

> +static char *below_stack(void)
> +{
> +	unsigned long start, below, gap =3D 256UL << 10;
> +	struct rlimit rl;
> +
> +	if (stack_bounds(&start, &below) || getrlimit(RLIMIT_STACK, &rl))
> +		return NULL;
> +	/* Stay clear of the limit and of whatever is mapped below. */
> +	if (rl.rlim_cur !=3D RLIM_INFINITY && rl.rlim_cur < (8UL << 20))
> +		return NULL;
> +	if (start - below < (64UL << 20))
> +		return NULL;
> +	return (char *)(start - gap);
> +}

[ ... ]

> +	p =3D below_stack();
> +	ASSERT_NE(p, NULL);

[Severity: Low]
Does below_stack() fail with EFAULT on CONFIG_STACK_GROWSUP
architectures like PA-RISC?

It unconditionally returns start - gap below the [stack] VMA, where
vma_expand_down() always returns -EFAULT when the stack grows upward.

In addition, TEST_F(fault, stack) calls below_stack() three times while
growing the stack downward by 256 KiB each time, but only skips on NULL
for the first call.  If the initial gap is just over 64 MiB, the second
or third call returns NULL and fails ASSERT_NE(p, NULL) instead of
skipping.

[ ... ]

> +#define NR_UPDATES	40

[ ... ]

> +	/* Space for less than what is going to happen. */
> +	ASSERT_EQ(ioctl(p[0], IOC_WATCH_QUEUE_SET_SIZE, 8), 0);

[Severity: Medium]
Does hardcoding NR_UPDATES to 40 cause watch_queue_loss() to fail on
kernels with PAGE_SIZE > 4096?

watch_queue_set_size() rounds nr_notes up to a full page of
PAGE_SIZE / 128 notes (64 on 8 KiB pages, 128 on 16 KiB, 512 on 64 KiB).
All 40 updates then fit without overflowing, so seen equals NR_UPDATES,
lost stays 0, and the final assertions fail.  Scaling the update count
with page_size / 128 (for example, page_size / 128 + 8) would trigger
overflow on any page size.

> +	key =3D syscall(SYS_add_key, "user", "pipe_fault", "x", 1,
> +		      KEY_SPEC_PROCESS_KEYRING);
> +	if (key < 0)
> +		SKIP(return, "no keys");
> +	ASSERT_EQ(syscall(SYS_keyctl, KEYCTL_WATCH_KEY, key, p[0], 1), 0);

[Severity: Low]
Should this skip when KEYCTL_WATCH_KEY fails with EOPNOTSUPP instead of
asserting?

When CONFIG_WATCH_QUEUE and CONFIG_KEYS are enabled but
CONFIG_KEY_NOTIFICATIONS is disabled, pipe2() and add_key() succeed
while keyctl_watch_key() returns -EOPNOTSUPP, causing the test to fail
instead of skipping with a reason string.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D77
