Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182458;
	b=X12Oed6/78oLLwEKQ4kKFSsVZ+wz1zGZ2KnUsU9VrjnsmMdxKO6FiAJYkFBKcQovYk7B
	 t9M2aeNh5tIliwNN1+ROb0CEuA/TYK8aTL8q/rmAqGc4AaN7UCkCP5HFj4TizXpqvQz5s
	 1xT8sql0k+HkSsjGex03L7mZd9K6tNKAE3ARQ9WBrX8LH2utEZbkgz+sCAi+mzp/QlOdc
	 7qyfj7tueQrYmH0rUvjk/d5q6MjlRdVMgHCANU3yAuAeuHzSx/nUdfWKPQVOUeIROmGqb
	 Xo919WG+GY0S+nlLvlc/FKFmytpLjOsE5BCLtNSHkKprwHQ6WqRfH3VjAD9kGv09Rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L9t49UjYe6VE+l7CMp73P4FgMd5E+6LgwFewWXZt01E=;
	b=s+x2P70WxW/leMTDlBeAuKGKuCw/UhrtKDaKGkpeFmu/eAE65hv9G3dNX6Ky0Ql/f1EQ
	 b/0AS6h2VagNllHDhzdbFTChutfNIL0btt6Ie7XhHmTCuQus/r8rTrsOOZxggNS/0DsjA
	 lEW4G1V0JCFdABXYFuAzUw7f/HmJgS1N3EvREuZ6/G8MWx6XbNyRbro1H+OhWuAS4v1O0
	 98Zq5vqh/+VRx9MSqn2294YDenky8DYlxcSqo2yldx3l7A2iBgUF4ek/8zjgrfdt6HIOZ
	 t+xM0FFNpRKIkcK6codjvkGdDygU88qdwCuBglE9H82pN1jjyloCXqR0FZkVDUPcrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2XG64DZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A2A606A31F;
	Fri, 25 Dec 2026 07:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2XG64DZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AB6D1F000D9;
	Fri, 25 Dec 2026 07:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182457;
	bh=L9t49UjYe6VE+l7CMp73P4FgMd5E+6LgwFewWXZt01E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2XG64DZqTd88SoRDVBIYhIvAi33GLrGEmfx9aOe09icwV+jyZuo3SurI8ZN0Il0G
	 Oqy785XrCGy7+s9itYAzXvPcJuA0G16YBbd0636g7+9ok8kRrDPE2/A8DHC7y21ylz
	 6r+qmMTOXaafadA5D8B4iAknskRz40JsiM9azfCF5WOpne0VrviGWkUX/aa6TYnS2q
	 iml06tBfA51gKe7+yDtffnt5DSE7Bx0C/SxP/gwkC5nygvki8DOf9598ta955cbAeV
	 pDKApm4hrVc1u1ssK7+Kl2ZnqE26SRqEoZk8hOYIXnflvPqMklQs67QupkuR4QqRT4
	 BXFZAywYtGMWA==
Message-ID: <sashiko-outbox-287966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 3/4] net/smc: keep RDMA writes inside the send
 buffer and peer RMBE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224070622.31858-9-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
 <20261224070622.31858-9-mjambigi@linux.ibm.com>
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
Date: Fri, 25 Dec 2026 07:07:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/smc: smc_tx_sendmsg() clamps negative writespace to full
  sndbuf
--

commit 345221d93cd301ebdaab70f89dc37cdbdc008af4
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

net/smc: keep RDMA writes inside the send buffer and peer RMBE

This commit bounds RDMA writes in smcr_tx_rdma_writes() and
smc_tx_rdma_writes() to stay within the send buffer and the peer RMBE
regardless of cursor wrap values.

> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 5db15ae92d8ce..87088cc76fcec 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c

[ ... ]

> @@ -505,31 +503,24 @@ static int smc_tx_rdma_writes(struct smc_connection=
 *conn,
>  		return 0;
>  	}
>  	smc_curs_copy(&prod, &conn->local_tx_ctrl.prod, conn);
> -	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
> =20
>  	/* if usable snd_wnd closes ask peer to advertise once it opens again */
>  	pflags =3D &conn->local_tx_ctrl.prod_flags;
>  	pflags->write_blocked =3D (to_send >=3D rmbespace);
> -	/* cf. usable snd_wnd */
> -	len =3D min(to_send, rmbespace);
> +	/* cf. usable snd_wnd. The window follows the peer's consumer cursor,
> +	 * which comes off the wire: write at most one RMBE per call.
> +	 */
> +	len =3D min_t(size_t, to_send, rmbespace);
> +	len =3D min_t(size_t, len, conn->peer_rmbe_size);

[Severity: Medium]
In the same file, can smc_tx_sendmsg() overwrite unsent send buffer data if
conn->sndbuf_space becomes negative?

Commit "net/smc: validate the peer consumer cursor in CDC messages" added a
clamp in smc_tx_sendmsg() that maps a negative writespace to
conn->sndbuf_desc->len instead of 0, and the wait check earlier in the loop
only tests !atomic_read(&conn->sndbuf_space):

net/smc/smc_tx.c:smc_tx_sendmsg() {
    ...
		if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {
    ...
		writespace =3D atomic_read(&conn->sndbuf_space);
		if (writespace < 0 || writespace > conn->sndbuf_desc->len)
			writespace =3D conn->sndbuf_desc->len;
		copylen =3D min_t(size_t, send_remaining, writespace);
    ...
		atomic_sub(copylen, &conn->sndbuf_space);
    ...
}

If conn->sndbuf_space ever goes negative (such as after signed overflow from
unbounded atomic_add() in smc_cdc_tx_handler()), smc_tx_sendmsg() skips
smc_tx_wait(), overwrites unsent data in sndbuf_desc->cpu_addr, and
subtracts copylen again to drive sndbuf_space further negative each loop.

Checking atomic_read(&conn->sndbuf_space) <=3D 0 before waiting and clamping
negative writespace to 0 (or re-waiting when writespace <=3D 0) would preve=
nt
overwriting live send buffer data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224070622.3185=
8-6-mjambigi@linux.ibm.com?part=3D3
