Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624352;
	b=TYtcuDLqj7wOjjaqoIn6ehJQ7aAl04fMEKXYJvqOFy6UIYCRym3ZnKresBmmog3QuK6/
	 lQKPYo0VaMRlxy6MArpdiMLA5rWX0FI3ncI0zebI0/0neiJQKbxS/W74wc2bOb8mKHDGp
	 7KKXcITl+Ytm0jN6+igAwy4frHkTyuT+FmigKQqOxWSlaUQIDdABvQTqRkeYqagtgUiMD
	 bY4CVpVJ65e9s0Labs52H7PFYJENBdzZyh1RL6No97Tj8nlGHEuLRiPIVmTGGIvA10YIi
	 yRgAixlro2O0dZCQ8yLiFkdlJmZGUz4YmN7YozEI5yU+b27XQHKn9rR4hk4ii+Rso/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nkhSaz28Q1iNAPsbyA3Y+EZIEUvATmFvUaATSrfarEU=;
	b=J3K5BgVhoVgKACwv7Xbm/GaccUmqr5KymNXYAJDop1GN0ZJ9VvNjxNQrmPjSPgP2T5yJ
	 j4vPV4FQO3q8xu2igHu2ivIdZx3mae4a/bp/vXesX7QCtUG7dBa6IhZJ0dyOhuNWjN1Oi
	 tFPliul4BQCPcwOBdha7Hdq+LnAwWVuf3aebokX/Fvg/NdAlrEhlwUig0d5B/gRoZCEzM
	 /sMGvK9fcIMRH6MHRHOtSwq31F35ypLxUCi/erqRGMTSC6Dz3BwISmvRvYmdir0h5Kk1n
	 1LBm6Xkab4VF/XXnC8q5YSnkyE7AYg+7POFZ99r1NVLIG/r8s+kUuB71gMm6Ddc/p1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENr3t6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404E7606A32D;
	Fri, 18 Dec 2026 20:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENr3t6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14EDB1F000D9;
	Fri, 18 Dec 2026 20:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624351;
	bh=nkhSaz28Q1iNAPsbyA3Y+EZIEUvATmFvUaATSrfarEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HENr3t6bbnUIxW3a7n2itOP+0KkejhBbqSirMLdKwwZYyrQsLPrrnrQ1CwAEw/C4t
	 wO7y56e0FI3O/f/Mc7Ex/XYKjCi537NhGe4bA3vJrksryQQnEHVvDgX0NLUZKs9Oux
	 gL1ChWjLe96VP1AxulXqBIvcp7OOS08nNSDd0cx4mYumFiK8GMvMpfKgm8osePQEjK
	 5bqgSXCpfOKqG07f/VcR5gCbyN1W0TMv/8fLF83/XsGpV9NNj7C8up1EyAD5zIg8se
	 InWZinRHTVeqk2JzZPi6j1JYCyWphWayV0f59opmfPtTY3qu8ZEIXK4yDDzAU9hoya
	 2DDR8/97tAlDA==
Message-ID: <sashiko-outbox-278611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 82/83] selftests/pipe: test splicing big replies
 into /dev/fuse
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-82-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-82-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:05:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/pipe: under-aligned buffers in queue_reply() can
  deadlock test
- [Low] selftests/pipe: /tmp dir leak on SKIP in
  dev_splice_wakes_writer()
- [Low] selftests/pipe: /tmp dir leak on error in mount_fuse_dev()
--

commit 9e437618a05249d1d49e5ecfa5a8260f1e8e639f
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test splicing big replies into /dev/fuse

This commit adds selftests in pipe_fuse.c verifying that splicing a
multi-buffer reply into /dev/fuse consumes the reply as a whole, rejects
short pipes with EINVAL without losing data, wakes waiting writers, and
keeps remaining buffers claimed across rounds when splicing to a file.

> diff --git a/tools/testing/selftests/pipe/pipe_fuse.c b/tools/testing/sel=
ftests/pipe/pipe_fuse.c
> index ce460c40c049b..c3027aea94504 100644
> --- a/tools/testing/selftests/pipe/pipe_fuse.c
> +++ b/tools/testing/selftests/pipe/pipe_fuse.c

[ ... ]

> +static ssize_t queue_reply(int wr, uint64_t unique, int nr)
> +{
> +	static struct fuse_out_header oh;
> +	static uint64_t data[REPLY_BUFS];
> +	struct iovec iov =3D { .iov_base =3D &oh, .iov_len =3D sizeof(oh) };

[Severity: Low]
Can oh or an element of data[] straddle a page boundary and deadlock
dev_splice_wakes_writer() in vmsplice()?

oh is 16 bytes with natural 8-byte alignment (4-byte on 32-bit x86), and
data[] has 4-byte alignment on 32-bit x86.  When an iovec crosses a page
boundary, vmsplice_to_pipe() splits it into two pipe_buffer slots instead
of one.

dev_splice_wakes_writer() sizes nr assuming oh and each data[i] take one
slot on a blocking pipe with no reader until queue_reply() returns, so an
extra slot blocks the final vmsplice() until timeout.  Aligning oh to 16
bytes and data to 8 bytes prevents page straddling.

[ ... ]

> +/* Mount a FUSE device that we serve ourselves, see mount_fuse_dev(). */
> +static int mount_own_fuse_dev(char *dir)
> +{
> +	if (become_mounter())
> +		return -1;
> +	/* Keep the mount to ourselves. */
> +	mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);
> +	return mount_fuse_dev(dir);
> +}

[Severity: Low]
Does mount_fuse_dev() leak the temporary directory in /tmp when open() or
mount() fails?

mount_fuse_dev() creates dir with mkdtemp() and returns -1 without
calling rmdir(dir) if opening /dev/fuse or mounting FUSE fails.
dev_splice_short() and dev_splice_wakes_writer() then skip without
removing dir, leaving an empty directory behind in /tmp.

[ ... ]

> +TEST(dev_splice_wakes_writer)
> +{
> +	char dir[] =3D "/tmp/pipe-fuse-dev-XXXXXX";
> +	pid_t getter, writer;
> +	uint64_t unique;
> +	int p[2], dev, nr;
> +	ssize_t len;
> +
> +	dev =3D mount_own_fuse_dev(dir);
> +	if (dev < 0)
> +		SKIP(return, "can't mount a FUSE filesystem");
> +	ASSERT_EQ(pipe(p), 0);
> +	/* The header and the words of the reply fill the pipe. */
> +	nr =3D fcntl(p[1], F_GETPIPE_SZ) / CHUNK - 1;
> +	if (nr < 1)
> +		SKIP(return, "pipe too small");

[Severity: Low]
Does this early return leave dir behind in /tmp when the pipe is too
small?

When fs.pipe-max-size is a single page for an unprivileged user, nr is 0
and the test skips after mount_own_fuse_dev() has already created dir
with mkdtemp().  Creating the pipe and checking nr before
mount_own_fuse_dev(), as dev_splice_short() does, avoids leaking dir.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D82
