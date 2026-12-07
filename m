Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658017;
	b=UytyM5gN7rDXBES51OO+Bu7bEAZgDFrt/xMC6EXOGWDqcqSKXluPx31ZAvs93VzsRWNW
	 fHHHaUhyBxIRqOuTZrf43QXsn8zbbQOwv2XYKYWqbkYIApoUrol8GT2tnozGhaqGg6f6c
	 hAwOf7CovRJUZN0E1Tn1IGtaQuUTMUc7mgYqnEj3Q47WcTsmDUIbQ1zse51WO3MSCmSZy
	 vzdMmDD8SeWMFEtw+iO0BQ6SL1cAFhXgnlGoUsGruRH3CEA9xfiz5CPH38K42ElgvNauB
	 v7pMk+hNsAa+6KJI1l1hgF9CeNjbGu1TmYRNl9PtvI7+DeXTAmti/2Q0wEnC0XjMioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rraJzoSMLbulZYSbOxVmG59r7QedLryeNJ0X+3LPU70=;
	b=gRte1XHXeh8R9dWmYt9Mm0XOYpeigBxXsd2xOb8RRPm5avLquO0eiHqFxwjqvcDj+N4S
	 fTE1syVm3b9DRzOBV2+D2y1flCj8ldwvt+NBSzIecXgS8QR+JPc+L1rKYhygFheoAOTTX
	 ju/F3X0mgsy23Xf9oZzvLoYxKpFrrVeNY2+3Sx/Xx7KEoasDYuN/8Cc+BROp76BnFOiL2
	 kWg4Xo4cTPbZ/2iXF5RilZOdAQdZ0H7rKONZmbNqfJqOOtO/N6I/TXV0lan+Scg3R1Itg
	 p5A5ycLySoVj6yFY5XksJsl8bzTIe2cOb4+9T5Ussrbv/se65pjn5MM10l8br00v6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNFKfShj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430DA606A322;
	Mon,  7 Dec 2026 15:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNFKfShj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08521F0093B;
	Mon,  7 Dec 2026 15:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658017;
	bh=rraJzoSMLbulZYSbOxVmG59r7QedLryeNJ0X+3LPU70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TNFKfShjzJQLw4nqY7N+czOO5MsN5TYSRDV2+O4xXggmkww/M/AT/XRbkkGczgf4U
	 weivnDDJfZorIuvfJ6Gz9YXnv3wcU7H8E9k4uTIL4zybMaQnDHctKsoKQ0ElaBkeaN
	 pEkNjbR4fUVw1Vt+yoHOtfC+6xdOAmJAWSTo25YUxmuB4gHbunvJQUHiMKT6z/bEA/
	 olwyL719s3OsmaGp7g/8VnPs6ifTmgMH5OuUS26oJoh7o38ADGeTuOrgeFScgQoZgB
	 NLS68sRWOvAwrXhw8ZjnJK+xsmJS9whI/ygKY7UxIHcWSVyRAAh+91RW2eyaQp2wrZ
	 QMdlkalFgCkqA==
Message-ID: <sashiko-outbox-254375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qican Ma" <goonsomeway@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <179657019280.87140.86612621177254460@gmail.com>
References: <179657019280.87140.86612621177254460@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:40:16 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/smc: cancel_work_sync() on uninitialized abort_work in
  __smc_release()
--

commit 3f847957733e69d72a0797b434bdbc3f818d9570
Author: Qican Ma <goonsomeway@gmail.com>

net/smc: serialize clcsock release against CDC receive path

This commit frees the SMC connection before releasing clcsock in
__smc_release(), cancels conn.abort_work with the socket lock dropped,
and guards the CDC receive and TX corking paths against accessing a
freed connection's clcsock.

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12b..4fb326d56b2a5 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -313,13 +313,24 @@ static int __smc_release(struct smc_sock *smc)
>  	sk->sk_prot->unhash(sk);
> =20
>  	if (sk->sk_state =3D=3D SMC_CLOSED) {
> +		if (!smc->use_fallback) {
> +			/* abort_work takes lock_sock() itself; cancel it with
> +			 * the lock dropped so that the cancel_work_sync() in
> +			 * smc_conn_free() cannot deadlock against it. The
> +			 * sock_put() compensates the sock_hold() of the
> +			 * scheduler when the work never ran.
> +			 */
> +			release_sock(sk);
> +			if (cancel_work_sync(&smc->conn.abort_work))
> +				sock_put(sk);
> +			lock_sock(sk);
> +			smc_conn_free(&smc->conn);
> +		}

[Severity: High]
Can cancel_work_sync() run on an uninitialized smc->conn.abort_work here?

smc->conn.abort_work is only initialized in smc_conn_create(), not in
smc_sk_init().  Closing an unconnected SMC socket such as
socket(AF_SMC, SOCK_STREAM, 0) followed by close() transitions it to
SMC_CLOSED without ever calling smc_conn_create().

cancel_work_sync() then runs on a zeroed work_struct and hits
WARN_ON(!work->func) in __flush_work(), which any unprivileged user can
trigger deterministically and panic systems with panic_on_warn.
Initializing smc->conn.abort_work in smc_sk_init() or gating the cancel
on connection creation would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179657019280.87140.=
86612621177254460@gmail.com?part=3D1
