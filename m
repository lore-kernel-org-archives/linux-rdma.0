Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624430;
	b=mvnlPa/uBnJ/5WFFrnxHb9tn4GT6Ff74VpXw1fTmUp5hEt9A25Bg1y087hRYo/KX0gog
	 O5vxuPYafQgfDfdL2mvrl4taCux7pnizTkHCjGd2yp9gqgHA5XaZ9wg6VUr5PA78Jgmwl
	 Ltc57Mls5OOqCVBrtXyScTRW6SiFfZ91Lwtev9977INAUt+8cC35NI3d0+rbOfFYXDblC
	 /26AfPJ/pS+GiaiVmo4fFagkxGgmqWvO6t6vGsK47p/GOM0fhY7xXq2I+hkGXIJ/U8hYM
	 vPGXAj4eC3UJY7uTZK/7HZFVTiRwuW9AkXjtjYpqELaD1Kbt//kfZMx47h/Ihzormzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QEQfxsColNGBOmN2v6F//JTYxEQkzrODStM7YVP1cRk=;
	b=CkfrClxc1aahptPc0zcDiJIlDS9z/Gdjc9ftVbIAUYZBV/qa1fLL71zoYP1e/VgJBHdm
	 5kto3xnxJU097TKB+Kn5tECfHf9mhXM81StahjE3Q1WRDvCzPX9l6M3PkIBdHY1w6pESh
	 VgzFXOaOFJ4psZ7FgjgEehiacSc2/Ju8lZ5iotxFKZRDLtsq+KdyBwUSpehs1Rvap3mpF
	 y3JywbVz15SFTnkxnRNEtq+UcbpncIKImUg9j4s1h4xIJ/oP0x8h+QomtRBdK1kOvT3mn
	 fW7yqsPbr3g3djWTp9YaYy1jlx6xGYRleRdskkqUCoQZtWEbJvvgZEoSg6uBQmZZu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9gI8OYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B935E606A32D;
	Fri, 18 Dec 2026 20:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9gI8OYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378C11F000D9;
	Fri, 18 Dec 2026 20:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624430;
	bh=QEQfxsColNGBOmN2v6F//JTYxEQkzrODStM7YVP1cRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9gI8OYIvDCzBlXqDaWHpUf2MBuwboDrsVpZwVTg+zl8XekZHevpnyF0ahA88gA5L
	 dndJ/D+KK4wgk+MJWb24kSyr9LuY32KRuDQb7GWr7CndRcxadMuaMd+wJ/Ze8sH8xx
	 ytrkDa7Y4qpDT7i8Yhq9jCmcEHvCmjVMVCbgSUPUqSGvr38u/iNMXhBQp0lzf6XA4/
	 cfgXN34k3NTKj/Kd+Ff/Mi/quG38WAVekKIAo51wYCOI4Kd6SlOdk9Ul8XjgoTa54m
	 FHzgYUGmrqKSfO/I2w+z7VnYkhl6CtDu8NT/ekJFxM3quyiMFjQ7uLOPRgpXr19HsX
	 3nDt2Y36M/Pug==
Message-ID: <sashiko-outbox-278615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 81/83] selftests/pipe: test the bounds of a lock
 hold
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-81-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-81-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:07:08 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/pipe: write_bigger_in_pieces() misses 256-page
  commit bound check
- [Low] selftests/pipe: read_long_contiguous() unscaled total wraps
  32-bit size_t
- [Low] selftests/pipe: 64 * HOLD_BYTES wraps to 0 in
  splice_takes_what_was_there()
- [Low] selftests/pipe: startup race and busy-spin in fionread_sampler()
- [Low] selftests/pipe: nowait_after_splice() omits splice() into a pipe
  (opipe)
- [Low] selftests/pipe: write_past_pool tests assert F_SETPIPE_SZ
  instead of skipping
--

commit 1715cefa3bbb4534f72ee35bffa8a6e787c27479
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test the bounds of a lock hold

This commit adds the pipe_hold selftest and a page_rounds() helper to
verify user-visible pipe behavior across bounded lock holds, including
multi-hold reads and writes, splice() and tee() bounds, and RWF_NOWAIT
after splice() and vmsplice().

> diff --git a/tools/testing/selftests/pipe/pipe_hold.c b/tools/testing/sel=
ftests/pipe/pipe_hold.c
> new file mode 100644
> index 0000000000000..088493282d14c
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_hold.c
> @@ -0,0 +1,446 @@

[ ... ]

> +TEST(read_long_contiguous)
> +{
> +	const size_t chunk =3D 32 * page_size, total =3D 16384 * page_size;

[Severity: Low]
Should total in read_long_contiguous() scale with page_rounds() like the
other tests in this file?

On 64 KiB page kernels, 16384 * page_size transfers 1 GiB instead of
64 MiB, which risks hitting kselftest's 30-second default timeout.  On
32-bit systems with 256 KiB pages, 16384 * page_size equals 2^32 and wraps
size_t to 0, so the write loop never executes and the test silently passes.
Using page_rounds(512) * chunk keeps total at 64 MiB across page sizes.

[ ... ]

> +static void *fionread_sampler(void *arg)
> +{
> +	struct sampler *s =3D arg;
> +	unsigned int seq;
> +	int count;
> +
> +	while (!__atomic_load_n(&s->stop, __ATOMIC_RELAXED)) {
> +		seq =3D __atomic_load_n(&s->seq, __ATOMIC_ACQUIRE);
> +		if (!(seq & 1) || ioctl(s->fd, FIONREAD, &count))
> +			continue;
> +		if (__atomic_load_n(&s->seq, __ATOMIC_ACQUIRE) !=3D seq)
> +			continue;
> +		s->seen++;
> +		if (count % s->step)
> +			s->odd++;
> +	}
> +	return NULL;
> +}

[Severity: Low]
Can fionread_sampler() miss all odd seq windows and cause spurious
EXPECT_GT(s.seen, 0) failures in write_long_whole(),
write_past_pool_whole(), and write_bigger_in_pieces()?

Those callers start write_and_drain() right after pthread_create() without
waiting for fionread_sampler() to start, and write_and_drain() never
voluntarily blocks when the pipe fits the write.  Meanwhile,
fionread_sampler() busy-spins without yielding while seq is even.

On a 1-vCPU VM or with small page_rounds() counts on large-page kernels,
write_and_drain() can finish and set s.stop before the sampler runs
ioctl(FIONREAD) during an odd seq window, leaving s.seen at 0.  A startup
handshake before write_and_drain() would avoid this race.

[ ... ]

> +TEST(write_past_pool_whole)
> +{
> +	const size_t sizes[] =3D { 9 * page_size, 16 * page_size };
> +	unsigned int i;
> +	char *buf;
> +	int p[2];
> +
> +	ASSERT_EQ(pipe(p), 0);
> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);

[Severity: Low]
Should write_past_pool_whole() and write_past_pool_merges() use
big_pipe(p, PIPE_BYTES) and SKIP() instead of asserting F_SETPIPE_SZ?

Without CAP_SYS_RESOURCE, __alloc_pipe_info() caps initial slots below 16
when 16 * PAGE_SIZE exceeds pipe_max_size (e.g. on 256 KiB page kernels
with the default 1 MiB limit) or over pipe_user_pages_soft.  F_SETPIPE_SZ
then returns -EPERM, failing both tests instead of skipping.

[ ... ]

> +TEST(write_bigger_in_pieces)
> +{
> +	const size_t size =3D 2 * HOLD_BYTES;
> +	struct sampler s =3D { .step =3D HOLD_BYTES };

[ ... ]

> +	EXPECT_GT(s.seen, 0);
> +	EXPECT_EQ(s.odd, 0);

[Severity: Medium]
Does write_bigger_in_pieces() actually verify that the 512-page write
shows up in 256-page pieces?

Both count =3D=3D 0 and count =3D=3D 2 * HOLD_BYTES satisfy count % HOLD_BY=
TES =3D=3D 0
in fionread_sampler().  If the kernel committed all 512 pages in one lock
hold (ignoring PIPE_HOLD_BUFS in __pipe_reserve()), s.seen would still be
non-zero and s.odd would stay 0, letting the test silently pass.

Recording whether an intermediate count of HOLD_BYTES (0 < count < size)
was observed would catch that regression.

[ ... ]

> +TEST(splice_takes_what_was_there)
> +{

[ ... ]

> +		n =3D splice(p[0], NULL, null, NULL, 64 * HOLD_BYTES, 0);
> +		ASSERT_GT(n, 0);

[Severity: Low]
Can 64 * HOLD_BYTES wrap to 0 on 32-bit systems with 256 KiB pages?

HOLD_BYTES is 256UL * page_size, which is 64 MiB (2^26) with 256 KiB pages,
so 64 * HOLD_BYTES equals 2^32 and wraps to 0 in 32-bit size_t.  splice()
then receives len =3D=3D 0, returns 0, and fails ASSERT_GT(n, 0).

[ ... ]

> +TEST(nowait_after_splice)
> +{

[ ... ]

> +	ASSERT_EQ(write(p[1], page, sizeof(page)), sizeof(page));
> +	ASSERT_EQ(splice(p[0], NULL, null, NULL, sizeof(page), 0), sizeof(page)=
);
> +	ASSERT_EQ(vmsplice(p[1], &iov, 1, 0), sizeof(page));
> +	ASSERT_EQ(vmsplice(p[0], &iov, 1, 0), sizeof(page));
> +
> +	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), -1);
> +	EXPECT_EQ(errno, EAGAIN);
> +	EXPECT_EQ(pwritev2(p[1], &iov, 1, -1, RWF_NOWAIT), sizeof(page));
> +	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), sizeof(page));

[Severity: Low]
Should nowait_after_splice() also exercise splice() into p[1] before
checking RWF_NOWAIT on the write end?

FMODE_NOWAIT is tracked per struct file, and commit "splice: don't clear
FMODE_NOWAIT on pipes" removed separate pipe_clear_nowait() calls for
ipipe and opipe in __do_splice().  Because this test only splices out of
p[0], a regression clearing FMODE_NOWAIT on opipe would not be caught.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D81
