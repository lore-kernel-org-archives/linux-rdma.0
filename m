Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942912;
	b=cGnjj0g+KdWhP57QB0HFvPWOZanTmvOCx3xlfIlcTqlCCxeqhPjveTpLX+zeCDqzX6Lp
	 WTcJDsaY4619uGFnz4XKU1iUyedQrGM97b0D2Wua/iwxgprc8DjE+zHKEiT0DQJzKSxzq
	 uFw3qy7REac91qbyB8i5t5XrOYPGnEcCsTCjehfpSovGTbJtonzUlEfkJJuBE3lDbl2+h
	 mcK4ru91LuODU7nl0Jk94L54J2X/UFXjFqq4+OC5fc4DkIlSJFaVDS56il73dl0TApjZu
	 iKL4hU+CyfU+5s5Fqtx/d7GMPIqNPgUqrOnIAkf0iPRdDD0SSX5u9HBLYynAjDHCQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pxpTwNbmpP8QISouk8/lYtIwRgFn5B0sl5q1t+hh5NY=;
	b=pv8Ngt2N9BKdpIuXoGmIw98aaZPCcAPRu/us9YDJ13VkzNlwPGN6vyqFdu2n7I1rqFtw
	 TcN5yR1qICe2ohzxO49MAhIr+vtMjWqbcp7DN0tvhZhsH1bsC45BwRJREdt9k12+BPCId
	 AWOF/GgZHGR82k2UMWVFsbZRRy3zLL3rMixLmnEdDfylFJ8orxhNe8GVhRwpIrDuYWFaG
	 T44YbYh+LaQ2xrRfWUp1BkwOIQjGfirhKHaIqe6rNuTkVP7E4wi4tZw1FIDolpsC1jWAb
	 oq0LtIuxKOit4e65cbN7iGr0sh/n2ky9f2bjYu6qmVEadSLiujQfputgRZUB74kXLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKEpc4qA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47689606A32F;
	Thu, 10 Dec 2026 22:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKEpc4qA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C64E1F00A04;
	Thu, 10 Dec 2026 22:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942911;
	bh=pxpTwNbmpP8QISouk8/lYtIwRgFn5B0sl5q1t+hh5NY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OKEpc4qA0EYDqCX/U4SmI8XBG/dLfjcMQ3X+eenKYT+CWywBtLMIaBPtNz5jgHUWy
	 5TVbzGYcAeLun84m/r05G66mEvfRTr7yvDB+tuOhodSm5mG491Dokr6Os9rH9sXugY
	 Tem2m1jDIxR4hzH8AVZ5XX45i08sNcXUmDEfVvZp88pnZG6jUvWmlLOub4gtYpeAYR
	 IZgG7vkG22pCd/jjyF6NT02HKCUde40qugvaZaYYPxm2KYt6czR4s1eCDoKCaC7HaF
	 BRYcZ4smD5D/Wy2SjqpmRgJYvyxf5dwrLj0zykZyBDmp3BmhkFma+ZdK1HKcPjk4WA
	 3nskEf0W8OsMQ==
Message-ID: <sashiko-outbox-262165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] selftests: net: test who waits for a close with
 SO_LINGER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
 <20261209-work-net-linger-v1-6-d45eef1440b2@kernel.org>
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
Date: Thu, 10 Dec 2026 22:48:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: net: wait_exit() does not kill or reap child on
  timeout
--

commit d6bcfef72430a6019440116e64c44ab76a8a5722
Author: Christian Brauner <brauner@kernel.org>

selftests: net: test who waits for a close with SO_LINGER

This commit adds a networking selftest testing SO_LINGER close() behavior
for TCP, MPTCP, and SCTP sockets across AF_UNIX garbage collection,
timeouts, signals, and task exit.

> diff --git a/tools/testing/selftests/net/so_linger.c b/tools/testing/self=
tests/net/so_linger.c
> new file mode 100644
> index 0000000000000..36f3dc1b35380
> --- /dev/null
> +++ b/tools/testing/selftests/net/so_linger.c
> @@ -0,0 +1,557 @@

[ ... ]

> +/* Wait for @pid to exit. Return its exit code or -1. */
> +static int wait_exit(pid_t pid)
> +{
> +	const struct timespec ts =3D { .tv_nsec =3D 1000000 };
> +	struct timespec start;
> +	int status;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	while (elapsed_ms(&start) < WAIT_MS) {
> +		if (waitpid(pid, &status, WNOHANG) =3D=3D pid)
> +			return WIFEXITED(status) ? WEXITSTATUS(status) : -1;
> +		nanosleep(&ts, NULL);
> +	}
> +	return -1;
> +}

[Severity: Low]
Can wait_exit() leave the forked child running as an orphan when it times
out?

If a child stays blocked past WAIT_MS, callers fail via EXPECT_EQ() and
return without killing or reaping pid.  FIXTURE_TEARDOWN(so_linger) only
closes the sockets, and __wait_for_test() in kselftest_harness.h only
kills the process group on the 30-second timeout, not on KSFT_FAIL.

The orphaned child can then keep running alongside later tests for the
rest of LINGER_LONG if closing self->sfd does not unblock it.  Tracking
the child PID in the fixture and killing and reaping it in teardown after
closing self->sfd would avoid leaking the child process.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-net-l=
inger-v1-0-d45eef1440b2@kernel.org?part=3D6
