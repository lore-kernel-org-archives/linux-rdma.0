Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961228;
	b=Z6Z3jYeNaWu+CPMqV6cQ0BrDxfWiNofHoDQdLUKKjAT5Ju90Jk6zvdq2rycYncTFX1ZA
	 Gzy/n1VlbltpEZ5Oyfq3rTdxWOT9OaIXp5ouPlfhMqhCdGvwr18/Kd7oOO052B0Z4x5xy
	 lm/juisHBz3sZtdWA3K/CKdJo9dAfuGs1vi9jvInRJdopHPXwpJacEuA+7gBjGRRZB4v9
	 RHxk44qFOobhVOG6TwV9oDBXJdUm/EE9X/VDcMWrPBFug46djCdiTfUyFK69fKVXsfSAS
	 rDtrbGCimX/5KWIXd+ncHG7YR7behtBbevER/otAQGLaUNxzmxxa157PMe5EUfD9OGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Gg7/TEdtwc6TIFazIJbjqMttMeNveLzo/0gsIy+mOwg=;
	b=mTEk4bwIuaiy9eD/gdrQj8DXHhzlaFv1i/3qFiB8jM1d7BUj3RerqewJ1nsrq/ghw3o6
	 1+EEq+sKz+EkJerxDvYOCTZqXc2QaKo8b1mqbpwTL9sbsemh/Icv3Ll1FtMXd0lNCGOzg
	 1kSl+LEhJweYk5OXM5KCsXUDR+QSu5q2gX3FAo7qd8btkTa5H7L6hSBf6yRH/dGkBfp1X
	 AbQCV96UC2hGZl1fnNZ8PQY9Mg3bygBWu/DwBTxrsouaRCOTgCzn7TwRNcgHhBvWPUI6w
	 VUkra7cFjYxFyTQsOWCwmaUGPseLHN6rC5N+di1rZULBBVD8QUk+ao+1d5n0IAVMqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E84VLEhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF507606A31C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 14:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E84VLEhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4237A1F00897;
	Sun, 29 Nov 2026 14:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795961228;
	bh=Gg7/TEdtwc6TIFazIJbjqMttMeNveLzo/0gsIy+mOwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E84VLEhKLphlpZ6FcvJEGKe2U1feunuX6NkkdG2XylapdMuWmJ7XZcvgH0a/agxSK
	 r+VsS/14v+1fysyYjDMq2aO82NbDrjttN1oQf3wowTb4nBTFB6FbjmjndMeH6PS1kF
	 9NxXq+1Ce3pCZWUBaMsUHN0gBZ567gqyLLY7cxXc1aPmpGr7lhcUFevOHp5wCdk7is
	 oI7koX7UPkQbwSXUSO+4R4dvdbjIdXKuiNOajF6IIO/KyciMT+J4PJcGawosGR8hEk
	 R1B61A4gDEovILb9c9MxXAtvP8upN+PbSe+nzsTh+T6teAT3opx4azeeL/aAKy/g6A
	 wNNIEdxn5SlMg==
Message-ID: <sashiko-outbox-239681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 rdma-rc] RDMA/iwcm: Handle CLOSE before passive
 establishment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129135257.80754-1-bugs@stellman-greene.com>
References: <20261129001745.78689-1-bugs@stellman-greene.com>
 <20261129135257.80754-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:07:07 +0000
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
- [High] RDMA/iwcm: BUG_ON() in cm_conn_est_handler() on race with
  destroy_cm_id()
--

commit ca6826a9ffc5ebdff07e4969c6a9471c1e22af28
Author: Andrew Stellman <astellman@stellman-greene.com>

RDMA/iwcm: Handle CLOSE before passive establishment

This commit updates cm_close_handler() to handle IW_CM_EVENT_CLOSE while a
passive connection is in IW_CM_STATE_CONN_RECV, and teaches
cm_conn_est_handler() to ignore a subsequent IW_CM_EVENT_ESTABLISHED after
the ID has moved to IW_CM_STATE_IDLE.

> diff --git a/drivers/infiniband/core/iwcm.c b/drivers/infiniband/core/iwc=
m.c
> index 94a92434063ae..3ce99640f9ae6 100644
> --- a/drivers/infiniband/core/iwcm.c
> +++ b/drivers/infiniband/core/iwcm.c
> @@ -867,9 +867,10 @@ static void cm_conn_req_handler(struct iwcm_id_priva=
te *listen_id_priv,
>   * FPDU mode.
>   *
>   * This event can only be received in the CONN_RECV state. If the
> - * remote peer closed, the ESTABLISHED event would be received followed
> - * by the CLOSE event. If the app closes, it will block until we wake
> - * it up after processing this event.
> + * remote peer closes after establishment, ESTABLISHED is followed by
> + * CLOSE. If it closes before establishment, CLOSE can arrive first.
> + * If the app closes, it will block until we wake it up after processing
> + * this event.
>   */
>  static int cm_conn_est_handler(struct iwcm_id_private *cm_id_priv,
>  			       struct iw_cm_event *iw_event)
> @@ -885,6 +886,11 @@ static int cm_conn_est_handler(struct iwcm_id_privat=
e *cm_id_priv,
>  	 * from a callback handler is not allowed.
>  	 */
>  	clear_bit(IWCM_F_CONNECT_WAIT, &cm_id_priv->flags);
> +	if (cm_id_priv->state =3D=3D IW_CM_STATE_IDLE) {
> +		/* CLOSE won the race with passive establishment. */
> +		spin_unlock_irqrestore(&cm_id_priv->lock, flags);
> +		return 0;
> +	}
>  	BUG_ON(cm_id_priv->state !=3D IW_CM_STATE_CONN_RECV);

[Severity: High]
Can cm_conn_est_handler() still hit BUG_ON() if destroy_cm_id() transitions
cm_id_priv->state from IW_CM_STATE_IDLE to IW_CM_STATE_DESTROYING before the
trailing ESTABLISHED work item takes cm_id_priv->lock?

Previously, IWCM_F_CONNECT_WAIT stayed set until cm_conn_est_handler() ran,
keeping destroy_cm_id() blocked in wait_event().  With cm_close_handler() n=
ow
clearing IWCM_F_CONNECT_WAIT and moving cm_id_priv->state to
IW_CM_STATE_IDLE, destroy_cm_id() can proceed while a queued
IW_CM_EVENT_ESTABLISHED work item is already entering cm_work_handler():

CPU0 (iwcm_wq)                    CPU1
cm_work_handler() [CLOSE]
  cm_close_handler()
    state =3D IW_CM_STATE_IDLE
    clear_bit(IWCM_F_CONNECT_WAIT)
    wake_up_all(&connect_wait)
cm_work_handler() [ESTABLISHED]
  !test_bit(IWCM_F_DROP_EVENTS)
                                  destroy_cm_id()
                                    set_bit(IWCM_F_DROP_EVENTS)
                                    spin_lock_irqsave(&lock)
                                    state =3D IW_CM_STATE_DESTROYING
                                    spin_unlock_irqrestore(&lock)
  process_event()
    cm_conn_est_handler()
      spin_lock_irqsave(&lock)
      state =3D=3D IW_CM_STATE_IDLE (false)
      BUG_ON(state !=3D IW_CM_STATE_CONN_RECV)  <-- BUG()

Checking for IW_CM_STATE_DESTROYING alongside IW_CM_STATE_IDLE (as
cm_close_handler() does) would avoid this crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129135257.8075=
4-1-bugs@stellman-greene.com?part=3D1
