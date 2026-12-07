Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628112;
	b=qF5XnA7TdpuOtQGuGZr6eFDCau5UO+OwxwmuZYxqBdg0I1ICutSJLuyAjtWWjzh9MCHU
	 PojmOLwRWpbEnarMG/OAIblm04peh2mx+R/Y79XXPDYgRifPeCXRAycoFa5Xu96hIW3eU
	 viQV+a+DS7KOnPiZM1EbcJPNIceZuIdb+EToGq6IRGXLWHbRN5xXMT6i7TA4F7RMBSeRx
	 M7bPsvwSZz98lDH6R2xBwqPg5mKSxjkgV+OUjnQAHeELsDobvnbES8dJ1Be20JO18+s5w
	 XCPjAvrmTMmdMASBZYxYotWnY9z5/TPHSEpeTp0ibSyF4eaUS0Seq5oZP/Y+FW3bguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dSuNaq+LsWOyAjO7Pydya4SBpiw7/iau/rQ9r+mdeH8=;
	b=YlbPlszXpYQlVzp2RaHV+RRNphPmBkwHPvCutxCrKjXNBKup17tfgPZFXsXOi48A1aOH
	 Ms3rmd7jSki8R2QGr3RaFXpAvnn4KqtaplMCdqhsIlSa30B+epc6kp1XDf5tiP8WOa7l3
	 UPXGJbJ6y/0BGzGT3rq58E2tM2XYzAxpIxwP/T86Xr+NpXZbnAJZhmokv8/OHNPbEBuJ5
	 VqCWGF1+Y0IAMqY09tCGSoiTuCsQfAu9twmJLrn9OfkAxuwIv4YhHggpjmGg+NYeu/FKC
	 gpsbsRNQbKslzMxiPari4YSNajC/XMxkttNW4JeSDJTX7z8KOqFF3x3fUF5XPETCC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfhFUoWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2FE606A336;
	Mon,  7 Dec 2026 07:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfhFUoWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A179D1F00A07;
	Mon,  7 Dec 2026 07:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628111;
	bh=dSuNaq+LsWOyAjO7Pydya4SBpiw7/iau/rQ9r+mdeH8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PfhFUoWt7KaRbTWejjevU6hn65P13oqt9Ktp+SnXB6M0q1tWzW7cnpeteClIWZuVK
	 ZSb262/E4kXo1K9eHoJgU5aAWd5xLMxRyZeAOcZoFEafACfPYbfjLwEqlxZG1hnRNp
	 QtTvK5NiERTHG6T/52Lx5resTigl+KeGqFecV343HxCAtpGt1UzpF6eyZrMWU6X3N2
	 1CVsGhXI8mrFmuE0XzP+I+LF1NSnAwC6bIVpiWaYVUCHBm+ZT/b2Ye5/Dd+FPF5uu9
	 saMHgEGDyJMtgxS8Pt9P64AHx+0yYDzqvZHPKw3/ihqs2bqKNhG4El5YQu2v27uds4
	 Y8nxvEH6s8RXA==
Message-ID: <sashiko-outbox-253482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 8/8] net/smc: switch the cursors of a connection
 in SMC_APPCLOSEWAIT1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
 <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:21:51 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net/smc: race between smc_switch_conns() and smc_conn_free()
  corrupts refcnt
- [High] net/smc: UAF of conn->sndbuf_desc in smc_switch_cursor() on
  close()
- [Medium] net/smc: smc_switch_cursor() re-queues tx_work during
  smc_close_active()
--

commit 0b4e7060c3e20dd37d448a297a862c8f271a5c75
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/smc: switch the cursors of a connection in SMC_APPCLOSEWAIT1

This commit removes SMC_APPCLOSEWAIT1 from the list of closing states in
smc_switch_conns() that skip smc_switch_cursor(), so connections in that
state perform full cursor switching and failover validation during a link
switch.

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a32f676b19f81..a4783d73bd375 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1165,11 +1165,13 @@ struct smc_link *smc_switch_conns(struct smc_link=
_group *lgr,
>  		/* conn->lnk not yet set in SMC_INIT state */
>  		if (smc->sk.sk_state =3D=3D SMC_INIT)
>  			continue;
> +		/* not SMC_APPCLOSEWAIT1: data can still be sent there,
> +		 * see smc_tx_sendmsg() and smc_tx_sndbuf_nonempty()
> +		 */
>  		if (smc->sk.sk_state =3D=3D SMC_CLOSED ||
>  		    smc->sk.sk_state =3D=3D SMC_PEERCLOSEWAIT1 ||
>  		    smc->sk.sk_state =3D=3D SMC_PEERCLOSEWAIT2 ||
>  		    smc->sk.sk_state =3D=3D SMC_APPFINCLOSEWAIT ||
> -		    smc->sk.sk_state =3D=3D SMC_APPCLOSEWAIT1 ||
>  		    smc->sk.sk_state =3D=3D SMC_APPCLOSEWAIT2 ||
>  		    smc->sk.sk_state =3D=3D SMC_PEERFINCLOSEWAIT ||
>  		    smc->sk.sk_state =3D=3D SMC_PEERABORTWAIT ||

[Severity: High]
Can removing SMC_APPCLOSEWAIT1 from this check allow smc_switch_conns() to
double-put from_lnk and leak a reference to to_lnk when close() races with
the link switch?

With SMC_APPCLOSEWAIT1 routed through the slow path, smc_switch_conns()
drops lgr->conns_lock, sleeps in smc_cdc_get_free_slot(), and then calls
smc_switch_link_and_count() without rechecking conn->freed or
smc_conn_lgr_valid(conn).  When the peer has already closed, a local close()
transitions directly to SMC_CLOSED and calls smc_conn_free().

The commit message notes that smcr_buf_unuse() waits on the LLC flow and
lgr->llc_conf_mutex, but smcr_buf_unuse() skips llc_conf_mutex if
smc_llc_flow_initiate() returns -ETIMEDOUT (or if smc_lgr_claim() delists
lgr->list concurrently, or smc_conn_abort_work() already unregistered conn):

CPU0                              CPU1
smc_switch_conns()
  read_unlock_bh(&lgr->conns_lock)
  smc_cdc_get_free_slot()
    (sleeps waiting for slot)     smc_release() -> smc_close_active()
                                    sk->sk_state =3D SMC_CLOSED
                                  smc_conn_free()
                                    conn->freed =3D 1
                                    smcr_buf_unuse()
                                      smc_llc_flow_initiate() -> -ETIMEDOUT
                                      (skips llc_conf_mutex)
                                    smc_lgr_unregister_conn(conn)
                                      atomic_dec(&from_lnk->conn_cnt)
                                    smcr_link_put(from_lnk)
  smc_switch_link_and_count(conn, to_lnk)
    atomic_dec(&from_lnk->conn_cnt)  <-- double decrement
    smcr_link_put(from_lnk)          <-- double put
    smcr_link_hold(to_lnk)           <-- leaked reference

The double smcr_link_put(from_lnk) can drop from_lnk->refcnt to zero and
invoke __smcr_link_clear() while the link is still active, causing a
use-after-free on its WR buffers, while the unmatched smcr_link_hold(to_lnk)
permanently leaks to_lnk and blocks link group teardown.

[Severity: High]
Does smc_switch_cursor() suffer a use-after-free on conn->sndbuf_desc even
when the link group stays listed and smcr_buf_unuse() blocks on
llc_conf_mutex?

smc_buf_unuse() handles conn->sndbuf_desc before conn->rmb_desc, and for a
vmalloc send buffer it calls smcr_buf_unuse(conn->sndbuf_desc, false, lgr)
without clearing conn->sndbuf_desc.  Because is_rmb is false,
smcr_buf_unuse() bypasses both the LLC flow and llc_conf_mutex; if
is_reg_err was set by an earlier failed smcr_link_reg_buf(), it immediately
frees conn->sndbuf_desc before reaching conn->rmb_desc.

CPU0                              CPU1
smc_switch_conns()
  read_unlock_bh(&lgr->conns_lock)
  smc_cdc_get_free_slot()
                                  smc_release() -> smc_conn_free()
                                    smc_buf_unuse()
                                      smcr_buf_unuse(sndbuf_desc, false, lg=
r)
                                        (is_rmb is false, skips mutex)
                                        smc_buf_free(lgr, false, sndbuf_des=
c)
                                          kfree(sndbuf_desc)
                                      smcr_buf_unuse(rmb_desc, true, lgr)
                                        (blocks on llc_conf_mutex)
  bh_lock_sock(&smc->sk)
  smc_switch_cursor()
    conn->sndbuf_desc->len  <-- use-after-free

Because bh_lock_sock() does not exclude lock_sock() held by close(),
smc_switch_cursor() can dereference the freed conn->sndbuf_desc->len before
checking smc->sk.sk_state !=3D SMC_CLOSED, causing a slab use-after-free.

[Severity: Medium]
Could smc_switch_cursor() re-queue conn->tx_work after smc_close_active()
has already canceled it and sent peer_conn_closed?

In smc_close_active(), sk->sk_state remains SMC_APPCLOSEWAIT1 across
cancel_delayed_work_sync(&conn->tx_work) and smc_close_final(conn) while
only lock_sock(sk) is held.  Since smc_switch_conns() uses bh_lock_sock(),
smc_switch_cursor() can run in that window, rewind tx_curs_sent, and
re-queue conn->tx_work.

CPU0                              CPU1
smc_close_active()
  cancel_delayed_work_sync(&conn->tx_work)
  lock_sock(sk)
  smc_close_final(conn)
    (sends peer_conn_closed)      smc_switch_conns()
                                    bh_lock_sock(&smc->sk)
                                    smc_switch_cursor()
                                      (sk_state =3D=3D SMC_APPCLOSEWAIT1)
                                      queue_delayed_work(..., &conn->tx_wor=
k)
  sk->sk_state =3D SMC_CLOSED
__smc_release()
  release_sock(sk)
  smc_clcsock_release()           smc_tx_work()
                                    lock_sock(sk)
                                    smc_tx_pending()
                                      smc_tx_sndbuf_nonempty()
                                        <-- RDMA write after close

When __smc_release() drops lock_sock(sk) around smc_clcsock_release(),
conn->freed is still zero and smc_tx_pending() does not check sk_state or
peer_conn_closed.  The resulting post-close RDMA write can target a peer
RMBE that has already been reused or revoked, risking data corruption or a
remote access error that tears down the alternate link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-b4-disp-7a=
a83bc6-v4-0-90de285008a0@proton.me?part=3D8
