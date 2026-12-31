Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725597;
	b=SkGqEyE5Yr33ghyiJ6Rng1gAHfeAFx4HwAE7bJD7mhjTzQz6ACdy36MTGsPIeRfzRZrb
	 mDO4Sje0Z7jpRDpPd43KVdwqWpXbSkT6SsW1ZcWcfRNHztFZybPMRKDl3olLcpFuMxuwB
	 qo6WssLSKmkVMFerg/CrBri01GGr2+0Sok/k5hzbMhCvFPN7QMhEJSSoY5vgGW7cQV3t9
	 ducyDBcUTpbvc1ad6rIGKHbQYUIdL6WU18zWolDHZSR8o3qyrYRCBOTJ2rlIzqyikAW9Q
	 xB4EHsvvQt17oI8Yqt/6Kcxv9BMERndDJx1bGvAUlEjtUNiA6qq7ZhA1QnVA65iqamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cWvGREYDqBYvYgRqj1sTRVrEaOqweXmHKFYMEH6sUcw=;
	b=vPMhLahxL/TXeIutvQg0tSh+vi2dffF4D0BYer+3sAbftd2x9lp9F9IanfmK/HnrJEvc
	 atVe+rDWceb9Q6mj44mThLdPxLebT0qX7rB2l8nF15PJ5MBHPgGSO0SLSS06584qE3GjC
	 pltlbLX+xjz0X9jNNkdZVBBbACKvd26vlJRV7uS3GNPagZQ2BkFiQIwwQPTyazj+kH4ho
	 VWPOFNjp1ot0l9iitjXnzCkBwZ/H+ajS9rye5eu3jwWfKXeUthyd2d0z9g6mZkdYipiHD
	 rhU06k/ORQGEhNXUObKojZZWqQYkDeh/HmrSIr4AYdm4wvf5Rek9jZTyfpBF254oZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpmHmiLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC44F606A31F;
	Thu, 31 Dec 2026 13:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpmHmiLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C611F000DA;
	Thu, 31 Dec 2026 13:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725597;
	bh=cWvGREYDqBYvYgRqj1sTRVrEaOqweXmHKFYMEH6sUcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpmHmiLRzp1FgSpAdAse1URi1tm6DY+sFr0DYR9fsWlQiC2FzgdPdv0NWBn6KSa4r
	 x/9Ni/bXkRVfcKymBTMgvyr+nnlBWyt0DzndYdSlRh4uaU+8YmYLfW41gRqGCUJTZI
	 n7Fx/D5UXwLDAyvYehFCr724koVCZFUMx4mHQWDwn0sF7cOILvOJquVCAHVJ8urESq
	 3Tg1WjZ1rFQoVrbeqHJIRGFgKfH11kR3GKZFHM6IID4gITq/l4ghtb+2MLnz4liM0+
	 BpONf4YCRHXTaDgENZHWZ70Fcc+bdMIyRSrtAY6XVzjZgUgwa06RUsGChmg0veculq
	 FQDI+4p5pJr8A==
Message-ID: <sashiko-outbox-293987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: fix use-after-free in retried SMC-D
 handshake
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juhyun Song" <juhy167.song@samsung.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <179863720386.595627.12998386009994276731@samsung.com>
References: <CGME20261230135940epcas2p2958d82a2e80a02e81629821bf223e338@epcas2p2.samsung.com>
 <179863720386.595627.12998386009994276731@samsung.com>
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
Date: Thu, 31 Dec 2026 13:59:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/smc: NULL dereference of conn->lgr in smc_cdc_rx_handler()
- [High] net/smc: NULL dereference of conn->lgr->tx_wq in
  smc_switch_cursor()
--

commit 6ceb0cc186d5b81bf338452db004baf5f514930d
Author: Juhyun Song <juhy167.song@samsung.com>

net/smc: fix use-after-free in retried SMC-D handshake

This patch clears conn->lgr in smc_conn_free() before dropping the
connection's reference to the link group, so a retried handshake on the
same socket does not dereference a freed link group.

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 747d13adcb7b5..fdb8c9ddf8ca0 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1313,6 +1313,7 @@ void smc_conn_free(struct smc_connection *conn)
>  	if (!lgr->conns_num)
>  		smc_lgr_schedule_free_work(lgr);
>  lgr_put:
> +	conn->lgr =3D NULL;
>  	if (!lgr->is_smcd)
>  		smcr_link_put(conn->lnk); /* link_hold in smc_conn_create() */
>  	smc_lgr_put(lgr); /* lgr_hold in smc_conn_create() */

[Severity: High]
Can clearing conn->lgr here cause a NULL pointer dereference in
smc_cdc_rx_handler()?

For SMC-R, smc_conn_free() runs under lock_sock(&smc->sk) without
acquiring bh_lock_sock(&smc->sk) or draining the RX tasklet.  An
in-flight smc_cdc_rx_handler() drops lgr->conns_lock before
smc_cdc_msg_recv(), so conn->lgr can be cleared before it is read:

CPU0 (<softirq>)                  CPU1 (process)
smc_cdc_rx_handler()
  read_lock_bh(&lgr->conns_lock)
  sock_hold(&smc->sk)
  read_unlock_bh(&lgr->conns_lock)
                                  smc_conn_free()
                                    smc_lgr_unregister_conn()
                                    conn->lgr =3D NULL
  smc_cdc_msg_recv()
    bh_lock_sock(&smc->sk)
    smc_cdc_msg_recv_action()
      smc_cdc_msg_to_host()
        conn->lgr->is_smcd        <-- NULL pointer dereference

smc_cdc_msg_recv_action() also dereferences conn->lgr->is_smcd when
updating consumed bytes, crashing in softirq context.  Using the cached
conn->is_smcd in the CDC RX path, or synchronizing conn->lgr clearing
under bh_lock_sock(&smc->sk), would avoid this regression.

[Severity: High]
Does this also race with smc_switch_cursor() dereferencing
conn->lgr->tx_wq during SMC-R link failover or link deletion?

smc_switch_conns() holds lgr->llc_conf_mutex rather than
lock_sock(&smc->sk), drops lgr->conns_lock, and may sleep in
smc_cdc_get_free_slot() before taking conn->send_lock.

Concurrently, smc_conn_free() skips smc_buf_unuse() when
!smc_conn_lgr_valid(conn) or list_empty(&lgr->list), clearing conn->lgr
without acquiring either lock:

CPU0                              CPU1
smc_switch_conns()
  read_lock_bh(&lgr->conns_lock)
  sock_hold(&smc->sk)
  read_unlock_bh(&lgr->conns_lock)
  smc_cdc_get_free_slot()
  spin_lock_bh(&conn->send_lock)
  smc_switch_cursor()
    smcr_cdc_msg_send_validation()
                                  smc_conn_free()
                                    conn->lgr =3D NULL
    queue_delayed_work(
      conn->lgr->tx_wq, ...)      <-- NULL pointer dereference

This causes a NULL pointer dereference in BH-disabled context.  Passing
lgr into smc_switch_cursor() (or using conn->lnk->lgr) would avoid
relying on conn->lgr here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179863720386.595627=
.12998386009994276731@samsung.com?part=3D1
