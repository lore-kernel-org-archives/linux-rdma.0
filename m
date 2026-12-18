Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624448;
	b=MoVkjOe6FTE9H6ec5JQ+pSkd2VcIRSGnP3/AIiqmvj+kS77R+pVvYUavSoi4X4v/D9jD
	 DhP4KChzADboSXwvnF7zLGRZIaAFs+JaA06Nf34lDFCbhvn/h33mBUWBbV75rbUP6+1u8
	 k3pVgxoSS3GUn8rMwJQYlAhRd+A72ykCgl6lygAIXR1Zu9+PU6YqxPEUfbGekWWeFZ1xb
	 ag7IRqW3DXSrWJ1K3iDOoSMch8nRKhRLa+dX9CH6pFOq551Nj7e7Tnq4NsoXYDkD1e1AU
	 ALbvW3db0l9fDiHGDZQSy+XMAVIxVvNJuKZfe6yaUW2fPHu5+/dX/74wWb6tgePG8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=glkpRwCLSXMBPFj9qOcHjJz3WmNQHAlcpPuIf6iKFj4=;
	b=aMGJdKJXg1b2dfz23fTzzYe85bBr0XCbSNnVxMZP/4q//XGUUV8wpzVTx5d01DGDkv+t
	 02a8QjVFM6NwlIDk//Kzvb0jLYcwC0IeSsqGEepMW0f4LV7t7VWAcTg9uM3TiPRZNwHnQ
	 1WMs03eQ9ttLCILforUv2wBRNsBmt9fQcoIYgrTUCP9NJApNtXsKFa4EiSQW2XwKlo9/K
	 5DhV3d9RuGkdqwkbZ2vUXBTF/Y7kPxllQLS1J3yqjKnB3ig9xAv+fW89QsfeXINJUrGpX
	 TeXhJZE8s6vi/HV8Li/9L5qx8RW22RjwtKt0e3DX0ljwaUhfIyzTgxWK4G305LP3psw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJBXfD75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5140E606A32D;
	Fri, 18 Dec 2026 20:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJBXfD75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F81F000D9;
	Fri, 18 Dec 2026 20:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624448;
	bh=glkpRwCLSXMBPFj9qOcHjJz3WmNQHAlcpPuIf6iKFj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJBXfD753xm05hPkahKDhj/OkOOpM5JSJFMqALbCNGgB5PFsKAdLIY11yfJNKadkx
	 H7vfIRX+holu41oZmrbbKlOy6Mmh4cwo7DppipJlnx2Mz4A0Z/W6BHkc2KPDjtozdg
	 oGhz/KuH0B8l4GMxL7ok0ZVkQ1wFB6opcvmoRKJ48Fxup0SRlAfhGaY7/irb6Ez2xy
	 XCGkRnLFwf+F8RKS2T3WdOMZkip9+ypJLJDpWQLxpBGxj/YJWADA3jO2x3A/hjuGd7
	 iHIpGo4wFYST+ORU4qvkHdHzsRiUQeeLttrjetB0JyFWu33eNQgdql0yn75Bxfh1ep
	 UBNDcrkMl5J5g==
Message-ID: <sashiko-outbox-278617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 73/83] selftests/splice: test splice() from a socket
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:07:26 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/splice: SMC UEID leaked globally on setup skip,
  fail, or timeout
- [Low] selftests/splice: assert instead of SKIP on pipe size or socket
  family limits
- [Low] selftests/splice: KCM lower TCP fd self->aux left open in
  close_* tests
- [Low] selftests/splice: rcvtimeo_second_reader() accepts spurious 0
  return
- [Low] selftests/splice: leaked fds and mmap on error paths in test
  helpers
- [Low] selftests/splice: orphaned child blocked in splice() on
  reader_leaves() fail
- [Low] selftests/splice: send_often() stalls 16-18s in
  rcvtimeo_second_reader
- [Low] selftests/splice: unaligned netlink reply buffer in smc_ueid()
--

commit ae5d297e9d729783e7120f3c4ab2fcc4f691c2d8
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() from a socket into a pipe

This commit adds a kselftest covering splice() and sendfile() from sockets
into pipes across Unix, TCP, UDP, MPTCP, SMC, TLS, and KCM sockets, along
with shared task-waiting helpers in pipe_util.h.

> diff --git a/tools/testing/selftests/splice/splice_socket.c b/tools/testi=
ng/selftests/splice/splice_socket.c
> new file mode 100644
> index 0000000000000..200f0d2a5fe23
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_socket.c
> @@ -0,0 +1,1576 @@

[ ... ]

> +	sv[1] =3D socket(family, type, proto);
> +	if (sv[1] < 0 || connect(sv[1], (struct sockaddr *)&addr, sizeof(addr)))
> +		goto err;
> +	sv[0] =3D accept(ls, NULL, NULL);
> +	if (sv[0] < 0)
> +		goto err;
> +	close(ls);
> +	return 0;
> +err:
> +	len =3D errno;
> +	close(ls);
> +	return -len;
> +}

[Severity: Low]
Does inet_pair() leak sv[1] if connect() or accept() fails?  The err path
only closes ls.

The same pattern appears in tls_pair(), kcm_pair(), and stalled_page(),
which return early without closing already-opened socket, bpf, or
userfaultfd descriptors or unmapping the page.

[ ... ]

> +static int smc_ueid(bool add)
> +{
> +	char eid[SMC_MAX_EID_LEN + 1], reply[4096];

[Severity: Low]
Can reply be unaligned when genl_talk() and smc_ueid() cast it to
struct nlmsghdr, struct nlmsgerr, struct nlattr, and __u16 pointers?

reply is a 1-byte-aligned char array placed next to the 33-byte eid array.
FIXTURE_SETUP(sock) calls smc_ueid(true) for the smc_native variant on
every architecture, so strict-alignment targets can hit SIGBUS or UBSan
alignment errors.  Aligning reply with NLMSG_ALIGNTO or using a union with
struct nlmsghdr avoids this.

[ ... ]

> +	if (variant->smc_native)
> +		self->ueid_added =3D !smc_ueid(true);
> +
> +	ret =3D sock_pair(variant->kind, sv, &self->aux);
> +	if (ret =3D=3D -EAFNOSUPPORT || ret =3D=3D -EPROTONOSUPPORT || ret =3D=
=3D -ENOPROTOOPT ||
> +	    ret =3D=3D -ENOENT || ret =3D=3D -EPERM || ret =3D=3D -EINVAL || re=
t =3D=3D -ESOCKTNOSUPPORT)
> +		SKIP(return, "socket type not available: %s", strerror(-ret));
> +	ASSERT_EQ(ret, 0);
> +	self->rx =3D sv[0];
> +	self->tx =3D sv[1];
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	signal(SIGPIPE, SIG_IGN);
> +
> +	if (variant->kind =3D=3D SOCK_KIND_SMC) {
> +		bool fallback =3D smc_fell_back(self->rx, self->tx);
> +
> +		if (variant->smc_native && fallback)
> +			SKIP(return, "SMC falls back to TCP");

[Severity: Medium]
Does this leak the KSELFTEST user EID in the kernel-global
smc_clc_eid_table whenever FIXTURE_SETUP(sock) skips or fails?

kselftest_harness.h leaves no_teardown set until setup returns with a zero
exit_code, so SKIP() (for example when SMC falls back to TCP) or an ASSERT
failure bypasses FIXTURE_TEARDOWN(sock) and never calls smc_ueid(false).
A timeout SIGKILL also skips child-side teardown.

Once leaked, the UEID persists after the test exits, breaks later sock.smc
fallback expectations, and causes subsequent smc_native runs to get -EEXIST
so self->ueid_added stays false and it is never removed.

[ ... ]

> +	pid =3D fork();
> +	ASSERT_GE(pid, 0);
> +	if (!pid) {
> +		close(self->pipe[0]);
> +		_exit(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0) !=3D =
sizeof(out));
> +	}
> +	ASSERT_EQ(wait_asleep(pid), 0);
> +
> +	/* The close may have to wait for the splice(). The sender doesn't. */
> +	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self-=
>tx), 0);

[Severity: Low]
Will the forked child stay orphaned and blocked in splice() if
wait_asleep() or pthread_create() fails?

kselftest_harness.h only kills the test process group on timeout, not on
SIGABRT assertion failure.  Because the child keeps self->tx open, parent
exit does not wake its splice().

[ ... ]

> +static void *send_often(void *arg)
> +{
> +	long long end =3D now_ms() + 8 * RCVTIMEO_MS;
> +	int fd =3D (long)arg;
> +
> +	while (now_ms() < end) {
> +		send(fd, "s", 1, 0);
> +		usleep(10 * 1000);
> +	}
> +	return NULL;
> +}

[ ... ]

> +	n =3D splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0);
> +	/* The braces are needed as an ASSERT is more than one statement. */
> +	if (n < 0) {
> +		ASSERT_EQ(errno, EAGAIN);
> +	}
> +	ASSERT_LT(now_ms() - t0, 4 * RCVTIMEO_MS);

[Severity: Low]
Should this also reject n =3D=3D 0?  send_often() never closes or shuts down
self->tx, so a buggy splice() that spuriously returns EOF under a racing
reader would pass both assertions.

> +	pthread_join(sender, NULL);
> +	__atomic_store_n(&sr.stop, true, __ATOMIC_RELAXED);
> +	pthread_join(reader, NULL);

[Severity: Low]
Does joining sender before stopping the threads stall every variant of
rcvtimeo_second_reader for the full 1600 ms send_often() loop?

Across all ten sock variants that wastes 16 to 18 seconds of the 60-second
runner timeout in settings, which risks spurious timeouts on debug kernels
or slower VMs.  Passing a stop flag to send_often() and setting it before
joining both threads avoids the idle wait.

[ ... ]

> +	close(self->rx);
> +	close(self->tx);
> +	self->rx =3D -1;
> +	self->tx =3D -1;
> +	/* A connection is torn down a moment after its last close. */
> +	usleep(QUICK_MS * 1000);

[Severity: Low]
Should close_before_read, close_out_of_order, and close_then_reuse also
close self->aux when it is >=3D 0?

For the KCM variant, kcm_pair() stores the attached lower TCP receive
socket in self->aux, so leaving it open until FIXTURE_TEARDOWN(sock) keeps
that socket alive during the teardown sleep and pipe read.

[ ... ]

> +	/* Neither pipe gets full as the socket holds less than this. */
> +	for (i =3D 0; i < 2; i++)
> +		ASSERT_EQ(fcntl(wr[i], F_SETPIPE_SZ, 1 << 20), 1 << 20);

[Severity: Low]
Should stream_two_pipes and stream_two_readers SKIP instead of asserting
when F_SETPIPE_SZ for 1 MiB fails, as unix_big_pipe does?

pipe_set_size() returns -EPERM for unprivileged callers when 1 MiB exceeds
pipe-max-size or user pipe page limits, causing false failures instead of
skips.

Similarly, the standalone tcp_urgent, unix_rcvlowat, and unix_big_pipe
tests assert on inet_pair() and socketpair() directly rather than skipping
on EAFNOSUPPORT when CONFIG_INET or CONFIG_UNIX is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D73
