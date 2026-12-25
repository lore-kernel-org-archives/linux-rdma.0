Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180381;
	b=F1PNBljx8lzul7Jfr1KvgvrAUwwpAFk7EIxrUSBi3+cmatm8JN6M7iYd7+rMj8/0SAlC
	 /ModB3SvhH0DxSX4WcvYlDBD0kO/qxWbiH0zi9VZAajdZ6eVnY27QwWW+RMRjBnnzwImW
	 U+VYYGb/Gy+BDQOXsq4F8yYntG9miHNvq3D0JzunMw9+dpzf0hfCJheu8/7FYUmFLP5Uz
	 F+r4lvSe2jiC4o4UA/rSb/ygXq5vY0c3K+8TJEdngn5mQPuJIz921g+P5kAV2mTmgWL5f
	 Kg9fkUl0rVcUH+v0CwvL9iiO3OhTfoi/VjEUAkpPV35UgYC42hDcSxp9jAfYwoWLIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yXW+EQF+atiZEZKDVW9ve3mCCnJzuO/G4d0KY7AQrsk=;
	b=zYp/3XfzO39sHUodhwL3urD4IzihjEkZetq0wQy6hKXMc6cLEEvVjsCWLgR9tTCAzK5V
	 p4uRZZg1vXa5ArNhzwUB/koLkk8x2DfdcECqSb4MiwbkPQUyQIwFKhmBu2H47ZKc4V0o0
	 CV4vQSB6MrsIdfzhwLx+9rEZYF4YNn/gHYKe7KujucRt4gBLEwE240IJhsXxh6UfpmWPw
	 PBogyNcqNmCK+UT6N5RKETIsgy7cX7pLUEJWhKUtATtBmXR2pcgmFOuiYVgl9GNufnDNp
	 ib4svx60G8QYwsBRa78Hch7uYLPJz+DR/Cp/64MytA/RoXKHcBbQG7odjpmyCCEiS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvAcghdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35F5606A31A;
	Fri, 25 Dec 2026 06:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvAcghdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D3D1F000E4;
	Fri, 25 Dec 2026 06:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180380;
	bh=yXW+EQF+atiZEZKDVW9ve3mCCnJzuO/G4d0KY7AQrsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvAcghdmO9wK1MN1oHkeOw6eBnbXd0VqYnCgVlzrEqivjtJhDPcLJjYscFkPmzbo5
	 HevegKXmT8cEUN61zBCtflmZvi58dVyxgC0YdG67I0tgACqvDOgHmdfU7hMU7LIOn2
	 BQxEPKeKdGHoCGAlx6yvqHLuyt++OLCZpz30jM7ljtBKgGmP/BQokOYoBQaYGcXKqg
	 HktsZVcmBCdYEeTLSNJSHNaf+hfoS50V8QkOY1xxSOg7TGhsH4Rh63mWeKpR5i9vgB
	 +BFlW2xXVaIbXY7K8dVtInGHTOqYeCe4jL8Bo59ab3LNYLLB5t7rTX30nPPU+4Jl0R
	 /Rsr6Y5/e/4ww==
Message-ID: <sashiko-outbox-287953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/smc: update link references in
 smc_cdc_msg_validate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Fri, 25 Dec 2026 06:33:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/smc: smc_cdc_msg_validate() drops failover CDC during
  SMC_INIT
- [Medium] net/smc: unsynchronized smc_link_usable() check in
  smc_cdc_msg_validate()
--

commit 98df68f26766466376cbfe1037573658a7198838
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

net/smc: update link references in smc_cdc_msg_validate()

This patch replaces the direct conn->lnk overwrite in
smc_cdc_msg_validate() with smc_switch_link_and_count() under
conn->send_lock, holds lgr->conns_lock across validation, and skips
connections in SMC_INIT or SMC_CLOSED.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..057eb3c7ccecf 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -305,26 +305,41 @@ static void smc_cdc_handle_urg_data_arrival(struct =
smc_sock *smc,
>  	sk_send_sigurg(&smc->sk);
>  }
> =20
> -static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_ms=
g *cdc,
> +/* Caller must hold read_lock_bh(&lgr->conns_lock) */
> +static bool smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_ms=
g *cdc,
>  				 struct smc_link *link)
>  {
>  	struct smc_connection *conn =3D &smc->conn;
>  	u16 recv_seq =3D ntohs(cdc->seqno);
> +	u8 state;
>  	s16 diff;
> =20
> +	/* Skip connections still in handshake (where link ref, final link
> +	 * assignment, and abort_work may not be settled) or already closed.
> +	 */
> +	state =3D smp_load_acquire(&smc->sk.sk_state);
> +	if (state =3D=3D SMC_INIT || state =3D=3D SMC_CLOSED)
> +		return false;

[Severity: Medium]
Can skipping SMC_INIT here silently drop valid failover-validation CDC
messages?

On a reused multi-link link group, smc_listen_work() sends CLC ACCEPT via
smc_clc_send_accept() and waits for CLC CONFIRM while sk_state remains
SMC_INIT until smc_listen_out_connected().  During this window the peer
can enter SMC_ACTIVE, send data, and trigger a link failover with lost
CDC messages.  Normal CDC reception and smc_close_passive_work() both
handle SMC_INIT explicitly.

If smc_cdc_msg_validate() ignores that failover-validation CDC, the
connection enters SMC_ACTIVE with out_of_sync still clear and later
regular CDC messages advance local_rx_ctrl.prod past lost RDMA writes,
risking silent RMB data corruption or a wedged connection.

Fixing the handshake setup directly (initializing abort_work before
registration, taking smcr_link_hold() under lgr->conns_lock in
smcr_lgr_conn_assign_link(), and holding conn->send_lock around
smc_switch_link_and_count() in smc_connect_rdma()) would avoid dropping
validation messages in SMC_INIT.

>  	/* check that seqnum was seen before */
>  	diff =3D conn->local_rx_ctrl.seqno - recv_seq;
> -	if (diff < 0) { /* diff larger than 0x7fff */
> -		/* drop connection */
> -		conn->out_of_sync =3D 1;	/* prevent any further receives */
> -		spin_lock_bh(&conn->send_lock);
> -		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> -		conn->lnk =3D link;
> +	if (diff >=3D 0)
> +		return false;
> +
> +	/* drop connection */
> +	spin_lock_bh(&conn->send_lock);
> +	if (conn->out_of_sync) {
>  		spin_unlock_bh(&conn->send_lock);
> -		sock_hold(&smc->sk); /* sock_put in abort_work */
> -		if (!queue_work(smc_close_wq, &conn->abort_work))
> -			sock_put(&smc->sk);
> +		return false;
>  	}
> +	/* prevent any further receives */
> +	WRITE_ONCE(conn->out_of_sync, 1);
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> +	if (conn->lnk !=3D link && smc_link_usable(link))
> +		smc_switch_link_and_count(conn, link);

[Severity: Medium]
Can smc_link_usable(link) race with link teardown and switch conn->lnk
onto a link that is already being cleared?

smc_cdc_rx_handler() holds only read_lock_bh(&lgr->conns_lock), which
does not exclude smc_link_downing() or smc_switch_conns() (which also
takes read_lock_bh(&lgr->conns_lock) and checks conn->lnk without
conn->send_lock):

CPU0 (RX on link1)                CPU1 (link1 teardown)
smc_cdc_rx_handler()
  read_lock_bh(&lgr->conns_lock)
  spin_lock_bh(&conn->send_lock)
  smc_link_usable(link1) -> true
                                  smc_link_downing(&link1->state)
                                  smc_switch_conns(lgr, link1, ...)
                                    read_lock_bh(&lgr->conns_lock)
                                    conn->lnk !=3D link1 -> skips conn
                                  smcr_link_clear(link1, true)
  smc_switch_link_and_count(...)  <-- pins clearing link1

Separately, smc_link_usable() returns true for SMC_LNK_ACTIVATING and
ignores link->clearing.  During smc_llc_cli_add_link() or
smc_llc_srv_add_link(), RX WRs are posted while state is
SMC_LNK_ACTIVATING, and their error paths call smcr_link_clear() without
smc_switch_conns().

In both cases abort_work fails to send the abort CDC (-ENOLINK), and
because smc_close_active_abort() moves SMC_ACTIVE and SMC_APPCLOSEWAIT*
sockets to SMC_CLOSED without calling smc_conn_free(), the cleared link
remains pinned until userspace closes the socket, blocking link slot
reuse and IB device removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224063248.2166=
6-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
