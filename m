Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624475;
	b=kJYIJ4HGgV8Yn5aMcYsaGgLY+QhfAE+jJmO1o9pltg4RJLy2d8LVhduXB9iFBt+olUny
	 UaaVKPF3C0yBZLQuYWm5qpqUXusHIAITWv4Go4NQbemx8/krdCqu5hO/W+D25x3HmT/ur
	 KNqpXTE45tanznoSED0+b0dLDCjl97PITrCPP0wahdK97ewKwBe2Odf2OoXOnsizvVwsm
	 GPVyeGJPDOTIuNCLJ7IICAzc/JhG7vVSBFu7m2rk/U1KLWxyMpyAofKDGaNd+uBPvVhro
	 D2fOz9oH8hQHYwIl/HJDImhpbQtJPmE594tiS9cJkTqu2hAuA7kSzEROl4xtFr/w3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ScbQ8ydRmSBZwqCe3cSPGAgZRrs7n4Z6kKTeJRUjstU=;
	b=f+5m2tf7GzEWc4JwEHz5RHK6sgFDyNP07OBZMrvmApQdBIMZrP5nv21uGnEpzZk32rkx
	 DytSfLjTH75g0iZYex+Os8oe/F+M1fFr+0S9OT1a/xXT2zr+FKL3EzYp+OI0O+I9odsSA
	 2ctVZqFXCsFBLFH6Rvg73X7OtkgGFmD3xzdnJaIfccfeH6QnqX+UYr/+r1qvMp2sSwqfP
	 /GnQpxnLX3AR/LIZwxaAboSt/sx1dKKnT+Mt5Owh7y3rtcI7mrlrLxtEYAcNfgFk1I7pK
	 pUfhV/Sb+dHMflifB4g2ny8D5F38yRBgRcYfcmJcvFggRItOeWbq179j8t3osH79sJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIAYg6sU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546B0606A32E;
	Fri, 18 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIAYg6sU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CA01F000D9;
	Fri, 18 Dec 2026 20:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624474;
	bh=ScbQ8ydRmSBZwqCe3cSPGAgZRrs7n4Z6kKTeJRUjstU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIAYg6sU5mSf9tzR7DPej/Gsp6/dfz021lIYyKrzxDnDY32HKrmy+kP5/xTo15qIH
	 qfy/7/7nsBcr3Fwq3Whr2IZtJFY7l1PP8fnxpCGBNbucfmjzoGVB07VSNkU5IPpQIQ
	 ccnsU34zkiv/4OIb/cn0bDTYHdHxnkZ1USYBIjeG2rd81xhJvWqzefrKwO/mvdfkD+
	 JDknojOLpZuJndyemZfpOa379GRJwuGtyicKQxf8Q3DkWJ3VY89D9YsHXY/NLL1F4g
	 o2TzBdu9UOytYacOl0wJwJ9RVZh6VPwnj05xfvfirD73+1AqgDGh9coAonCe0IlOJj
	 Kh9bNlQZTRiuw==
Message-ID: <sashiko-outbox-278620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 78/83] selftests/pipe: test data integrity with
 concurrent users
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-78-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-78-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:07:53 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/pipe: start_resizer() leaks infinite-loop child on
  ASSERT failure
- [Low] selftests/pipe: missing SKIP() for optional config prerequisites
  in pipe_integrity
- [Low] selftests/pipe: start_resizer() leaves fds 1 and 2 open in
  close_range()
- [Low] selftests/pipe: resizer holds write end open causing error-path
  hang
- [Low] selftests/pipe: contended.fill spins forever on early filler
  exit
- [Low] selftests/pipe: resizer holds read end open causing write hang
- [Low] selftests/pipe: splice_chain feeder leaks open socketpair
  descriptors
- [Low] selftests/pipe: missing settings file caps pipe_integrity at 45s
  timeout
- [Low] selftests/pipe: stream setup allocates unused 16 MiB memfd for
  anon tests
--

commit b49edf158452aa12bd97d2680cd75d99b13a6252
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test data integrity with concurrent users

This commit adds the pipe_integrity selftest to verify that data sent
through a pipe arrives once, complete, and in order under concurrent
readers, writers, splice/vmsplice users, page faults, and pipe resizing.

> diff --git a/tools/testing/selftests/pipe/pipe_integrity.c b/tools/testin=
g/selftests/pipe/pipe_integrity.c
> new file mode 100644
> index 0000000000000..ff4715729f371
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_integrity.c

[ ... ]

> +/* Keep changing the size of the pipe until killed. */
> +static pid_t start_resizer(int fd)
> +{
> +	static const int sizes[] =3D { 1 << 16, 1 << 20, 1 << 17, 1 << 18 };
> +	unsigned int i =3D 0;
> +	pid_t pid;
> +
> +	pid =3D fork();
> +	if (pid)
> +		return pid;
> +	/* Hold on to nothing else. Others wait for EOF on what we inherited. */
> +	if (dup2(fd, 0) < 0 || syscall(SYS_close_range, 3, ~0U, 0))
> +		_exit(1);

[Severity: Low]
Should close_range start at fd 1 instead of 3 here?  The resizer only uses
fd 0, and if the test is invoked with stdin and stderr closed, pipe() in
two_readers can assign p[1] to fd 2, leaving the write end pinned open in
the resizer so the readers never see EOF.

> +	for (;;) {
> +		/* Fails if what is in the pipe doesn't fit which is fine. */
> +		fcntl(0, F_SETPIPE_SZ, sizes[i++ % ARRAY_SIZE(sizes)]);
> +		usleep(500);
> +	}
> +}

[Severity: Medium]
Does this leak an infinite-loop child process whenever an ASSERT_* fails
after start_resizer()?

In kselftest_harness.h, __wait_for_test() only kills the process group on
timeout, not when a test child aborts via ASSERT_*.  Since resizer is a
local variable with no teardown cleanup, an assertion failure in
atomic.many_writers, two_readers, or splice_chain orphans it permanently.

The orphaned resizer keeps stdout, stderr, and the pipe open, which can
hang test runners waiting for output EOF.  Setting PR_SET_PDEATHSIG with a
getppid() check (or tracking resizer in fixture teardown) would prevent
this.

[ ... ]

> +	resizer =3D start_resizer(self->wr);
> +	ASSERT_GT(resizer, 0);
> +	close(self->wr);
> +	self->wr =3D -1;
> +
> +	for (i =3D 0; i < NR_WRITERS * NR_RECORDS; i++) {
> +		ret =3D read_full(self->rd, rec, variant->record);
> +		ASSERT_EQ(ret, 1);

[Severity: Low]
Can holding self->wr open in the resizer turn a writer failure or dropped
record into a timeout hang?  If any atomic_writer exits early, read_full()
blocks waiting for more records instead of seeing EOF and letting
wait_all() report the failing writer.  Passing self->rd to start_resizer()
instead, as two_readers and splice_chain do, avoids pinning the write end.

[ ... ]

> +	/* Through the read end so that the readers get to see EOF. */
> +	resizer =3D start_resizer(p[0]);
> +	ASSERT_GT(resizer, 0);
> +	close(p[0]);
> +
> +	for (i =3D 0; i < NR_RECORDS; i++) {
> +		record_fill(rec, PIPE_BUF, 0, i);
> +		ASSERT_EQ(write(p[1], rec, PIPE_BUF), PIPE_BUF);
> +	}

[Severity: Low]
What happens here if both counting_reader children exit early on error?
Because resizer still holds p[0] open, pipe->readers stays non-zero, so
once the pipe fills (the loop writes 8 MiB into at most a 1 MiB pipe)
write() blocks until the harness timeout instead of getting EPIPE/SIGPIPE
and letting wait_all() report the reader exit status.

[ ... ]

> +TEST(splice_chain)
> +{
> +	pid_t feeder, drainer, resizer;
> +	unsigned char *map, buf[65536];
> +	int file, p[2], sv[2];
> +	size_t got =3D 0, i;
> +	ssize_t n;
> +	int status;
> +
> +	file =3D memfd_create("pipe_integrity", 0);
> +	ASSERT_GE(file, 0);
> +	ASSERT_EQ(ftruncate(file, CHAIN_SIZE), 0);
> +	map =3D mmap(NULL, CHAIN_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, file=
, 0);
> +	ASSERT_NE(map, MAP_FAILED);
> +	for (i =3D 0; i < CHAIN_SIZE; i++)
> +		map[i] =3D chain_byte(i);
> +	ASSERT_EQ(pipe(p), 0);
> +	ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);

[Severity: Low]
Should missing optional kernel features call SKIP() with a reason string
instead of failing with ASSERT_*?

On kernels without CONFIG_MEMFD_CREATE or CONFIG_UNIX, memfd_create()
returns ENOSYS and socketpair(AF_UNIX, ...) returns EAFNOSUPPORT or
EPROTONOSUPPORT.  FIXTURE_SETUP(contended) and FIXTURE_SETUP(stream) have
the same missing ENOSYS skip.

In atomic.many_writers, memfd_create() is only called in the forked
writers, so without CONFIG_MEMFD_CREATE all writers exit immediately while
the resizer holds self->wr open and the parent blocks until timeout.

> +
> +	feeder =3D fork();
> +	ASSERT_GE(feeder, 0);
> +	if (!feeder) {
> +		size_t left =3D CHAIN_SIZE;
> +
> +		close(p[0]);
> +		while (left) {
> +			n =3D splice(file, NULL, p[1], NULL, left, 0);
> +			if (n <=3D 0)
> +				_exit(1);
> +			left -=3D n;
> +		}
> +		_exit(0);
> +	}

[Severity: Low]
Does feeder leak sv[0] and sv[1] open after fork()?  If drainer exits early
on a splice() error, resizer keeps p[0] open so feeder blocks once the pipe
fills while still holding sv[0], causing the parent's read(sv[1], ...) to
hang until timeout instead of seeing EOF.  Closing sv[0] and sv[1] in
feeder (or creating the socketpair after forking feeder) avoids this.

[ ... ]

> +			for (;;) {
> +				if (write(self->p[1], out, sizeof(out)) < 0)
> +					_exit(0);
> +			}
> +		}
> +	}
> +	close(self->p[1]);
> +
> +	while (got < FILL_SIZE) {
> +		n =3D read(self->p[0], buf, sizeof(buf));
> +		ASSERT_GT(n, 0);
> +		for (i =3D 0; i < (size_t)n; i++) {
> +			if (buf[i] =3D=3D 'w')
> +				continue;
> +			if (buf[i] !=3D fill_byte(got))
> +				break;
> +			got++;
> +		}
> +		ASSERT_EQ(i, n);
> +	}
> +
> +	ASSERT_EQ(waitpid(filler, &status, 0), filler);

[Severity: Low]
Can this loop spin forever if filler exits early or trailing bytes are
lost?  Because the competing writers keep feeding 'w' bytes into self->p[1]
indefinitely, read() never returns EOF and the parent never reaches
waitpid(filler, ...) until the harness timeout kills the test.

[ ... ]

> +FIXTURE_SETUP(stream)
> +{
> +	unsigned char *map;
> +	size_t i;
> +
> +	self->memfd =3D memfd_create("pipe_stream", 0);
> +	ASSERT_GE(self->memfd, 0);
> +	ASSERT_EQ(ftruncate(self->memfd, STREAM_SIZE), 0);
> +	map =3D mmap(NULL, STREAM_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, sel=
f->memfd, 0);
> +	ASSERT_NE(map, MAP_FAILED);
> +	for (i =3D 0; i < STREAM_SIZE; i++)
> +		map[i] =3D stream_byte(i);
> +	munmap(map, STREAM_SIZE);
> +}
> +
> +FIXTURE_TEARDOWN(stream)
> +{
> +	close(self->memfd);
> +}

[Severity: Low]
Does FIXTURE_SETUP(stream) need to allocate and populate the 16 MiB memfd
when variant->file is false?  For anon_64k_4k and anon_100k_64k,
stream_producer() is passed -1 and self->memfd is never used, so guarding
the setup and teardown with if (variant->file) avoids the wasted memory and
fill loop (and lets the anonymous variants run without CONFIG_MEMFD_CREATE).

[ ... ]

> +TEST_F_TIMEOUT(stream, pipeline, 120)

[Severity: Low]
Does tools/testing/selftests/pipe/ need a settings file with a higher
timeout?  Without one, tools/testing/selftests/kselftest/runner.sh caps the
entire pipe_integrity binary at kselftest_default_timeout (45 seconds),
which defeats the 120-second per-variant timeout requested here on slower
or debug kernels under make run_tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D78
