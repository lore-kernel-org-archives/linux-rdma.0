Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942911;
	b=M32D6f9ALnmZFLHGbTLbTgJkE04McAu72+6PsBdFDnwtJOajKUwIRBxV9qI2Vjb3cmfX
	 VPJsCJ61Jl93pxuty3+9dlK0opJsuIOdcc1Q0v4smxW7JEGDwgf9rJTRy7ebD/k0eZCff
	 Jrhwv9hddZQp9QOXZiXBVANwsDZsjjUCD+b8S+jyQzYoDJl01V+Lo1ionrRq9SMCLU+3W
	 y2/FVw1yi71hiJV54ElAtHnU+xXtwOqMD3vpgrlhTM6L0S3TJEe5Int1B6J7qZQQ71+Q/
	 AdbBBfpm86PBAdKEuamhwGN0XOsM25Mab1pk+B1JQSjoxFzUj2LyqgXMNgzQSR1rsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rIYDXo2hcrL1CRetxO9RErcORUGh9AeIrImZpJQrTCM=;
	b=ImtJCgpq5d91BJYEuQwviuVf76hNmeBvSwq2eXZ14QV1mZGW/j4Fm1oHeVP9ynE6mCGb
	 bmDnp1W9tkNpWBZEBuFrRAzx2pWPrKXzaRStOqer+JajcPpjrPAjg4RijhXIXYF6Q9g7A
	 nCTB2UMOPhtAxtMOKuGS1bHmOLKQH0p71KqufrKCOMVWTqw5Rd3M20mhKsMUK3J5BU9zY
	 Kq/7MCeFRCyyGn8ZcRLetyzvIUbO6fqVqJB4admSXpwSsXlgQ7TIGNBZPjsylI6lXEuJD
	 puMj+HlgzY+6LsJuZlLWFlzmwQ/doRvMeXAXcZ7VTCfmLbNpdbsGxvoylzNSuBAi5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbxKlef+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F67E606A31D;
	Thu, 10 Dec 2026 22:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbxKlef+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FFA41F0092B;
	Thu, 10 Dec 2026 22:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942911;
	bh=rIYDXo2hcrL1CRetxO9RErcORUGh9AeIrImZpJQrTCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbxKlef+BShX4EgTNIIPhdVRs1wWqooQ+6v8lcvmCxOwpPKuz6dOjABkMc8rlnvYi
	 vmK/MJbBlS2oSkYKLS0voSklZg8OBR3oDts0oR1jqfzBpgBhAOKK1x5+E9YuQsqfbP
	 L+AjjZrTsE6BAqiIgR7C2uMR9oe554Omx8DUs41BV1XIkghPxTpMnMWnrZLTLY36Zj
	 ShjF0UQZNgFdkidyq/uVdzKsWejdSfFKYKc5aDMyAE1w/AHWxC9jOgmvQXvllYGyqV
	 aB52SbO3uOdYkJsdeeq3rO++ACO3lqav7uVKMS94edwJBFW6/Ow2W0SvEJLlejpIoo
	 txccLwk3lVbBQ==
Message-ID: <sashiko-outbox-262164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] net/iucv: don't linger when no task waits for the
 close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
 <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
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
Date: Thu, 10 Dec 2026 22:48:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/iucv: __iucv_sock_close() still stalls delayed_fput() for
  2s per socket
--

commit aed858a0212a5b31dd65c6cd3b94fa622c273a0b
Author: Christian Brauner <brauner@kernel.org>

net/iucv: don't linger when no task waits for the close

This commit caps the disconnect wait timeout in __iucv_sock_close() to
IUCV_DISCONN_TIMEOUT when sock_close_has_waiter() returns false.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index ce13fe3c85b52..9ff7d73312f2d 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -428,6 +428,8 @@ static void __iucv_sock_close(struct sock *sk)
>  				timeo =3D sk->sk_lingertime;
>  			else
>  				timeo =3D IUCV_DISCONN_TIMEOUT;
> +			if (!sock_close_has_waiter())
> +				timeo =3D min(timeo, IUCV_DISCONN_TIMEOUT);
>  			iucv_sock_wait(sk,
>  					iucv_sock_in_state(sk, IUCV_CLOSED, 0),
>  					timeo);

[Severity: High]
Does clamping timeo to IUCV_DISCONN_TIMEOUT (2 seconds) instead of skipping
the wait still let __iucv_sock_close() stall delayed_fput() system-wide?

An unprivileged local user can leave N AF_IUCV sockets with skbs_in_xmit > 0
by having a non-reading peer fill sk_rcvbuf so iucv_callback_rx() defers
messages without triggering iucv_callback_txdone(), then hand those sockets
to delayed_fput() via an AF_UNIX SCM_RIGHTS reference cycle.

Because delayed_fput() drains delayed_fput_list serially in a single global
work item, waiting 2 seconds per socket blocks all deferred file, socket,
and inode releases across the system for 2 * N seconds.

Earlier in this series, commit "net/smc: don't wait when no task waits for
the close" sets the timeout to 0 instead of SMC's 2-second default when
!sock_close_has_waiter().

__iucv_sock_close() already handles returning early from iucv_sock_wait() by
falling through to IUCV_CLOSING, purging queues, and severing the path.
Should this skip iucv_sock_wait() when !sock_close_has_waiter() (or at least
for PF_KTHREAD callers)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-net-l=
inger-v1-0-d45eef1440b2@kernel.org?part=3D5
