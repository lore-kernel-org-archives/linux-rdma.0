Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624225;
	b=R6uxlIEQwtxzL+HqfW2YfOxyRR3JBMC7cS0SSVoIw43AQTZSSVgTl/GeaHfH70JZ50S1
	 DWV9BOUy0cRpRSU7wkGIKkwvBrAW2O9R4Id5lMBTH/QcxUgyXLvSAvxEwtbkHMPRodh9h
	 TwcqHRCA0Tzrpcy6T5JJ3556FCKMWHjnDh6DNwTuCl3KbIs6eSLYGU+NagNaRdrpF+R1A
	 wmePW4CocmOsbI5YXSK+A1F7nCgo2AJ1VfTBE72h7pysUz27df7fnkq1C8LcR/CqnuM7d
	 LzuARMH1CorH8WWvMwc3rsIMy//pUigf1w7vyGYLEID/BOVIEMEQ8ZjaaY/qS7Dgpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=janeWLwTmzZSKkIJYLQ+4hSWErxJYAIu0KW8KWwR7Rs=;
	b=2YcumQ3cbgIfHB4+xV9EhCOu1q/R29jh2mUxlWIekwDZjvw9o08Ky7PbPEN0gtswhqx3
	 BY6IesiLE721O05deCl1j1Hx63TgKgWJDP5uXh6amTBEjnpEPqdP3ZH72vCIWxUoq0EJw
	 ZcW5WrDI/EPJBXid1vlMedVM+dmKX2ZoZUCNnFVGWHQdV/b8ahZ3V7EPXco74xYK2UkZj
	 XNAsfQBG347IR1wf01pk/u0F7DhEl+1Ydy61PmtcXU/RQMLc30NEZDqEd2Vpql8boKHbI
	 v5Tf0iV9wDKslpnXc37Zdbzufb9uEWqXEjwF5vjuQ8kWzl0jM+j1KNf/01r8YfV3mvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJRE8Wnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFB7606A32D;
	Fri, 18 Dec 2026 20:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJRE8Wnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4776A1F000D9;
	Fri, 18 Dec 2026 20:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624224;
	bh=janeWLwTmzZSKkIJYLQ+4hSWErxJYAIu0KW8KWwR7Rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJRE8WnueUEYwwuiofv1tpZAVYBni/GLxcMSsRxpKXPXdB6KdQph6OqX7gEaBkArl
	 gp4LvwHKaSWi/MDaEbBNvJulbyjO9rvpswYSnR5a10Fb4PLl2oExBIlVHrCCVZzru2
	 Xu5lnY38jomI8OAUITKOgUtOBMUFWtuubFMApktP2Rpmh/wKdqphOxpkTWSSTnICba
	 bvs2rT0SrBSgHrHNPOh8sJcxfkoiMLpNDEPn6hFy7jfzWiLRm02CpesN+eLtgUGUCj
	 t+51tlFst8qNQCn4HL6It7X6avWmN4xnLTHZAoHLstW4MwOtw4Fek4L/Iz7LlOc57d
	 DHA1I8N6hE0Gg==
Message-ID: <sashiko-outbox-278608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 75/83] selftests/splice: test splice() out of a
 pipe, tee() and vmsplice()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-75-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-75-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:03:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/splice: build failure from missing pipe_util.h
  helpers
- [Low] selftests/splice: FIXTURE_SETUP() fails instead of skipping
  missing features
- [Low] selftests/splice: orphan child processes leaked on ASSERT
  failure or timeout
- [Low] selftests/splice: temp file leaked in /tmp on setup failure or
  test timeout
- [Low] selftests/splice: predictable /tmp path without O_EXCL or
  O_NOFOLLOW
--

commit 06a1b41715dc5e2b769fa1b1e55932a3a54e976f
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() out of a pipe, tee() and vmsplice()

This commit adds the splice_sink selftest to exercise splice() from a pipe
into files, sockets and terminals, along with tee(), pipe-to-pipe splice()
and vmsplice(), and adds a fill_fd() helper to pipe_util.h.

> diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/self=
tests/splice/Makefile
> index 5012a33030b25..8c2ee7345e4d0 100644
> --- a/tools/testing/selftests/splice/Makefile
> +++ b/tools/testing/selftests/splice/Makefile
> @@ -2,7 +2,7 @@
>  CFLAGS +=3D -O2 -Wall -pthread $(KHDR_INCLUDES)
> =20
>  TEST_PROGS :=3D default_file_splice_read.sh short_splice_read.sh
> -TEST_GEN_PROGS :=3D splice_file splice_socket
> +TEST_GEN_PROGS :=3D splice_file splice_sink splice_socket
>  TEST_GEN_PROGS_EXTENDED :=3D default_file_splice_read splice_read
>  LOCAL_HDRS +=3D ../pipe/pipe_util.h

[Severity: Medium]
Does adding splice_sink here break compilation of the splice selftests at
this commit?

between_retries() calls wait_exit(), and tee_signal_behind_splice() uses
nr_signals, count_signal and wait_exit(), none of which are defined in
pipe_util.h yet.  They are only introduced later in the series by commit
"selftests/pipe: test using a pipe while a splice() waits", which breaks
git bisectability.

> diff --git a/tools/testing/selftests/splice/splice_sink.c b/tools/testing=
/selftests/splice/splice_sink.c
> new file mode 100644
> index 0000000000000..76be893e983d1
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_sink.c

[ ... ]

> +FIXTURE_SETUP(sink)
> +{
> +	int sv[2];
> +
> +	signal(SIGPIPE, SIG_IGN);
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	self->path[0] =3D 0;
> +	switch (variant->kind) {
> +	case SINK_FILE:
> +		snprintf(self->path, sizeof(self->path), "/tmp/splice_sink.%d", getpid=
());
> +		self->out =3D open(self->path, O_RDWR | O_CREAT | O_TRUNC, 0600);
> +		ASSERT_GE(self->out, 0);

[Severity: Low]
Can opening a predictable path under /tmp without O_EXCL or O_NOFOLLOW
truncate an unintended target?

With the default kernel sysctls (fs.protected_symlinks=3D0 and
fs.protected_regular=3D0), a pre-created symlink at /tmp/splice_sink.<pid>
causes O_TRUNC and splice() to overwrite the symlink target when the test
runs as root on a multi-user system.  Using mkstemp() or O_TMPFILE reopened
via /proc/self/fd avoids predictable names and symlink races.

> +		self->back =3D open(self->path, O_RDONLY);
> +		ASSERT_GE(self->back, 0);
> +		break;

[Severity: Low]
Does this leak /tmp/splice_sink.<pid> on disk if the second open() fails or
if a sink.file test times out?

kselftest_harness suppresses FIXTURE_TEARDOWN(sink) when an assertion fails
inside FIXTURE_SETUP(sink), and a test timeout kills the test process with
SIGKILL before teardown runs.  Unlinking self->path right after opening
self->back (and on error before asserting) or using O_TMPFILE avoids
leaving the file behind.

> +	case SINK_UNIX:
> +		ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);
> +		self->out =3D sv[0];
> +		self->back =3D sv[1];
> +		break;
> +	case SINK_TCP:
> +		ASSERT_EQ(tcp_pair(sv), 0);
> +		self->out =3D sv[0];
> +		self->back =3D sv[1];
> +		break;
> +	case SINK_TTY: {
> +		struct termios tio;
> +
> +		ASSERT_EQ(openpty(&self->back, &self->out, NULL, NULL, NULL), 0);
> +		ASSERT_EQ(tcgetattr(self->out, &tio), 0);
> +		cfmakeraw(&tio);
> +		ASSERT_EQ(tcsetattr(self->out, TCSANOW, &tio), 0);
> +		break;
> +	}
> +	}

[Severity: Low]
Should missing AF_UNIX, AF_INET/loopback or PTY support skip instead of
failing with ASSERT_EQ()?

On kernels built without CONFIG_UNIX, CONFIG_INET or CONFIG_UNIX98_PTYS, or
in minimal environments without loopback or /dev/ptmx, these assertions
report hard test failures instead of calling SKIP() with a reason as
splice_socket.c does in FIXTURE_SETUP(sock).  Having tcp_pair() return
-errno instead of -1 would let setup distinguish missing support from
unexpected errors.

[ ... ]

> +		if (taker_first) {
> +			taker =3D start_idle_taker(rd, out, len, use_tee, &one);
> +			ASSERT_EQ(wait_asleep(taker), 0);
> +		} else {
> +			ASSERT_EQ(write(wr, out, len), len);
> +		}
> +		/* It waits for the socket with the data in hand or for data. */
> +		splicer =3D start_retrier(rd, sock, len, &one);
> +		ASSERT_EQ(wait_asleep(splicer), 0);
> +		if (taker_first) {
> +			ASSERT_EQ(write(wr, out, len), len);
> +		} else {
> +			taker =3D start_idle_taker(rd, out, len, use_tee, &one);
> +			ASSERT_GE(taker, 0);
> +		}

[Severity: Low]
Can an assertion failure here leave the forked splicer or taker child
running after the test aborts?

kselftest_harness only kills the test process group on a poll timeout, not
on SIGABRT from ASSERT_* failures, and the children inherit the fixture
pipe and socket descriptors without setting PR_SET_PDEATHSIG.  Because an
orphaned splicer still holds self->back open, closing it in
FIXTURE_TEARDOWN(sink) never triggers EPIPE and splicer loops on
SO_SNDTIMEO indefinitely.

tee_signal_behind_splice() has the same issue on its assertions and when
wait_exit(teer) times out and returns -1 before killing teer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D75
