Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622973;
	b=1TtvsUOx1oH/jzANkAJyS1F4QqEnAgSITFEyxdatdHLoObgWAiQ3DFyJmd+gHIOpEGHT
	 gqyZpumzFBw8WjcNLSKDDy2tuGLVGYNbajoJsFD+ovxRWGQttgBgZeWhAScgy84ygxWWf
	 zP6utEI9bcK76Ro8OPEJRdU9mAj28FKICxNX1QrhCBKNBA3GRAMPaB3JgjCml2D6JxT8n
	 /rABgv75K13E8/+BFnpPqouBCue9BZFVNmKZveZEV+Utu9KrIlG3ErJHwgug2vHXrOUpg
	 gfEkXe8Bvq10b6uehCTXKEEw/541++XPTH+7dOJjbkT2jtnHkWZKkkglM2mojYYKwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=akoYwIlKhnsq/nTZm6u7XO7xW9VRXpeK2iOCzOR1L50=;
	b=u6y15t5gzhZOWObpuyeHFdzGDXhNJR3TjkJ+7jm5a2y+pC2xF6wQKSBGxE0BbJWXmUOk
	 3ReGxV8B5C7g5NiMLPQIWhzkQh3ue3xuEYEY3mut5/gmHFRbitMys/U7Y8bmV3VtQVkVj
	 sbM4TrCrHgfhlKYvPHm+MKvDjIX/BlnrsZyzqZVfEHBjyqLTautyXYWOybqH/PTKL3W33
	 UbCO1l6bozpoDAHmqjA+5uHB9d1CjH+RD1AN8D/ARO5FMyyY4RV52j1fQbH/VQWSvvt93
	 EevmdsRpA2wqstYNrd4hKzPSbyZbfbr59yvQTg6UVAKvu2oJ8o62KD8AJDYae5uKNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmr6dhpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFFD606A33E;
	Fri, 18 Dec 2026 19:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmr6dhpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2121F000D9;
	Fri, 18 Dec 2026 19:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622973;
	bh=akoYwIlKhnsq/nTZm6u7XO7xW9VRXpeK2iOCzOR1L50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mmr6dhpQmsWVWxObPP+W98HfREn7OjiqmThTsnXrTJngM6unyspsAmqLDiL96U1TT
	 x0bFbhxYLpGeMqM6PyWyvVoN7DOl1+2zkB4oP6m0AlM/3hBAEJjrm83a/5xfM4JY9x
	 jg+eWINkRqGimW00I0Cls5yEu3G69YtmEo2r30Eq27Gmwb8iIg8fT2QCzpA1DpGrVh
	 9n/gac2h0IkIe+QENvO5HV6iTZXTo+TyrWPwauPLuE6Ye6Fif2/tkUmlkatpp/AxwQ
	 km6DdQEbLEUAPY4UQUtUdmqzF7CnRzmFFaY2y5eBtGM+f/7Srecmwk7V9lJwzONBcN
	 QsYFYlWBwLv6A==
Message-ID: <sashiko-outbox-278560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/83] net/smc: handle spliced data that is released
 out of order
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:42:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/smc: uncoalesced splice_list entries allow uncharged slab
  exhaustion
- [Medium] net/smc: smc_rx_consume_spliced() updates consumer cursor per
  entry
--

commit 3f22b8d74b26af0567b32ac460b42d3ad0d6440e
Author: Christian Brauner <brauner@kernel.org>

net/smc: handle spliced data that is released out of order

This commit tracks spliced receive buffer entries on conn->splice_list in
splice order so the consumer cursor and conn->splice_pending only advance
over contiguous released entries at the head of the list.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 55cb224b9058b..788535872fb2a 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -109,8 +109,59 @@ static void smc_rx_update_cons(struct smc_sock *smc,=
 size_t len)

[ ... ]

> +static bool smc_rx_consume_spliced(struct smc_sock *smc)
> +{
> +	struct smc_connection *conn =3D &smc->conn;
> +	struct smc_spd_priv *priv, *next;
> +	size_t len =3D 0;
> +
> +	list_for_each_entry_safe(priv, next, &conn->splice_list, list) {
> +		if (!priv->released)
> +			break;
> +		smc_rx_update_cons(smc, priv->len);
> +		len +=3D priv->len;
> +		list_del(&priv->list);
> +		kfree(priv);
> +	}
> +	/*
> +	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
> +	 * next splice starts so the two have to change under the same lock
> +	 * hold.
> +	 */
> +	return len && atomic_sub_and_test(len, &conn->splice_pending);
> +}

[Severity: Medium]
Could smc_rx_update_cons() be called once after the loop with the accumulat=
ed
len instead of on every entry?

Calling smc_rx_update_cons() per entry under lock_sock(sk) triggers
smc_tx_consumer_update() repeatedly as the drained prefix crosses
conn->rmbe_update_limit (10% of the RMB size), sending redundant CDC updates
instead of one batched update.

If smc_cdc_get_slot_and_msg_send() fails without advancing rx_curs_confirme=
d,
every remaining entry in the loop retries CDC transmission (which on SMC-R
can wait on link->wr_tx_wait for up to SMC_WR_TX_WAIT_FREE_SLOT_TIME) while
holding the socket lock.

[ ... ]

> @@ -122,21 +173,18 @@ static void smc_rx_pipe_buf_release(struct pipe_ino=
de_info *pipe,

[ ... ]

> +	priv->released =3D true;
> +	wake =3D smc_rx_consume_spliced(smc);
>  	release_sock(sk);

[Severity: High]
Does leaving released entries uncoalesced on conn->splice_list allow an
unprivileged user to exhaust uncharged slab memory?

If a user splices 1 byte into one pipe without reading it, then repeatedly
splices 1 byte into a second pipe and reads it, the second pipe frees its
slot on each read while the unreleased head entry stops
smc_rx_consume_spliced() from freeing the trailing entries.

Because smc_rx_splice() allocates struct smc_spd_priv with plain GFP_KERNEL,
this bypasses pipe-user-pages, socket, and memcg limits and pins one
kmalloc-64 object per byte of the receive buffer (4 MiB per socket at defau=
lt
net.smc.rmem, or up to 64 MiB per 1 MiB SMC-D socket via per-netns rmem).

When the head entry is finally released or the connection closes,
smc_rx_consume_spliced() or smc_rx_forget_spliced() also walks all
accumulated entries under lock_sock(sk) without yielding.

Coalescing adjacent released entries on conn->splice_list in
smc_rx_pipe_buf_release() would bound the list to at most twice the number =
of
live pipe buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D5
