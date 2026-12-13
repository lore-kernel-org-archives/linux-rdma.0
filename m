Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183666;
	b=kXcuIVeN3a1ITknoTtxEpcqWd5eFrPxEhW+BhFg/9mQ9B2ICJVe3Dkoaib/ciRXjSbyp
	 WZFqbUSSqxxWrmFT/gtDrB0v6wlzsO6vZROcAwVlX16g1OVAHRIfel11Ro7kWxs8LxYIF
	 zlx+uEYhLVryA06DRyR6ZawulZn71Qr4h7FG96LrB6e2FWgPDlYouJytdHfsxMJYmY8Qy
	 tN3uVK/P2wmzn3GTDrSwVe/A67DyjVikATqKN2XjbUFa7oHl/nKJbywoqkLvUCR0MzyTa
	 x3FWXvEqXUaDIUZnGGpAZu9Fo4PRib2Kdnkir9SjyQm3amEpY4NkTWmKcdJSraZfvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x0blU1Q2d0SXQV5Al2AJ+pJ8PMTG/7WQqsD1tnnEdrM=;
	b=kncdD6XKBw+a7JKfpvk7PfBy5+J+AhCb7cmNAl/qEqV2y1g4ifgqF7s0dh6+ddN0yCLg
	 rIHOq5+fSjIDszoRrCQLYy9hE5yrEOVF1ExrDkPn6ytIW/hU9NfYGxn25+LepE5hzVC2z
	 YgVY5sOPjpgkAdV8n0Gxyhgs1w55K2N5wmuo4Tqe4Jc5QaEhQIBv72E1z0aVZI/In6j19
	 YOGpQT/QyBOSDehLlLZ2zXIGj5LX+kPjnUKJhUscWGkoGC1NuOytRxdDw/4XVfR3aoj4x
	 FbzG1lGHyumwvAsQs6K5Voyezd+3yvR+VoXe8Q5cjo6b3c/K5rAnxtHjks0ie9MEy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4c+bbz2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BD3606A31D;
	Sun, 13 Dec 2026 17:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4c+bbz2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE501F00936;
	Sun, 13 Dec 2026 17:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183665;
	bh=x0blU1Q2d0SXQV5Al2AJ+pJ8PMTG/7WQqsD1tnnEdrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4c+bbz2Dx233I+/aVOSHUTvIzgF96v8YIuBurxufnuYNcXXWk09PsL6EKet6wWsc
	 AUeL6wWIZr91qaIU1pYQVox2r5+S4b9PwkWOp1ba6DlG2tBODmjIFFYmC9qYhmZnu9
	 JF6MUf2J/8eCdUI5fSrgDvUGss5AAbLfp0EhsKbIcju9roqlETlf2wwXZSIlTVU7Vo
	 2hwtKlmNsKrqE5SvpNneW19IqBuufFLLv49JtWSCeG79qbhO90f0c9HpKuJ4BYig9L
	 M0p11ZcDK2rIl+qju2G5iU4MnC1psvLIy7iJEu+8e3Ft3kyWKMunp0lO/JST4ijoZq
	 PNiv5VBJyWYkQ==
Message-ID: <sashiko-outbox-267107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net RESEND 1/1] net/smc: check the peer DMB before using
 it as sndbuf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261212174013.106-2-ihopenre@gmail.com>
References: <20261212174013.106-1-ihopenre@gmail.com>
 <20261212174013.106-2-ihopenre@gmail.com>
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
Date: Sun, 13 Dec 2026 17:41:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] net/smc: smcd_buf_attach() allows multi-attach and pooled
  DMB hijacking
--

commit f47fef5a6f11197b2723f97e97e57814e5d0d794
Author: Lee Seong Hyeon <ihopenre@gmail.com>

net/smc: check the peer DMB before using it as sndbuf

This commit validates the peer DMB in smcd_buf_attach() by rejecting the
buffer if its token matches the connection's own RMB or if its length does
not match peer_rmbe_size plus the SMC-D CDC header size.

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a3164201c1420..67a6a95593e14 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -2640,6 +2640,19 @@ int smcd_buf_attach(struct smc_sock *smc)
>  	if (rc)
>  		goto free;
> =20
> +	/* The token comes from the peer's CLC message. The DMB it names is
> +	 * about to be used as sndbuf with the DMB's real length, while
> +	 * peer_rmbe_size was derived from the dmbe_size of the same message.
> +	 * Both must describe the same buffer, and it can't be our own RMB.
> +	 */
> +	if (buf_desc->token =3D=3D conn->rmb_desc->token ||
> +	    buf_desc->len !=3D
> +	    conn->peer_rmbe_size + sizeof(struct smcd_cdc_msg)) {
> +		smc_ism_detach_dmb(smcd, peer_token);
> +		rc =3D -EINVAL;
> +		goto free;
> +	}

[Severity: Critical]
Can a remote TCP peer still trigger the same out-of-bounds read and write
by attaching two connections to a third connection's DMB?

Neither smcd_buf_attach() nor dibs_lo_attach_dmb() checks that the DMB
token belongs to the actual peer or that no other connection is already
attached to it; dibs_lo_attach_dmb() simply increments dmb_node->refcnt
for any token in ldev->dmb_ht.

Using the same CLC replay attack, a peer can open three connections to an
AF_SMC listener, learn their RMB tokens and real dmbe_size, and confirm
two of them with the third connection's token and matching dmbe_size.
Both pass these checks and share the third connection's RMB as sndbuf.

When one writer wraps its producer cursor and the other still sends with
wrap 0, smcd_cdc_msg_to_host() overwrites local_rx_ctrl.prod with no
monotonicity check.

Each flip makes smc_cdc_msg_recv_action() add smc_curs_diff() to
bytes_to_rcv beyond 2 * rmb_desc->len, so smc_rx_recvmsg() reads past
the DMB folio (and symmetrically for cons.wrap, sndbuf_space, and
smc_tx_sendmsg()).

Separately, smcd_lgr_match() ignores sock_net(sk) and UID, and
smc_buf_unuse() pools unused RMBs without unregistering their tokens.
An unprivileged local user can attach to an idle token and corrupt data
or inject CDC updates once another user or netns reuses that slot.

Enforcing exclusive 1:1 active-peer DMB attachment and link-group
isolation (along with wrap and space bounds in smcd_cdc_msg_to_host() and
smc_cdc_msg_recv_action()) would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212174013.106-=
1-ihopenre@gmail.com?part=3D1
