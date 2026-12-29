Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548661;
	b=mxKfoqynFy9rmuOfKsrqzIqE8fBJg/2AJjUdKfnbA2B6RcAqRFVhOWVd9N1M6RbLzwwW
	 t3I1M8vzg7rZRmbey2nPEW+X0w3Gy68qHprRXUfaXtRE2tP7Jlpx66gPrK10JmaC3UqVP
	 12fdZjI5moM5sinG2rEcRz0kQlOmkqqWPhgENfaJrNzDZzCrShhZIgrCgy75Rc381hFQA
	 ZW1Ey9J5ERsxv15M6+4taS4rMD9LhCmZa+VqIm6vac0S4z2ElQcPiIALRJ+ZGaDOw9IYw
	 XwIfv7NMiyAnwvV52G3c/aX6G/VA6lY+JeKl0GwLl2nEwxItGAikS3ZKmnJxXAFBacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0dBVrB8omoUR8lIFdqz1jnnS5x37MDYqlZ1O9+6fm5o=;
	b=pKD7wlMlZveQyql+FG/mU3V7XAiAt+SWnvSZww6wdc3AQVtCHADMVsAYaTGya2ZDQnS1
	 g6td3q/ejXNxpoO0XnVQhSWpyRGdxVhpoxRXy64B4SCUVa1Ddy56c0s4rSCGk//QghGAr
	 AM4NhQsq2vBldtKI5PvRFZMLevVaRCe0mQqRCRleEhE+lQ3B4LRed8kpU15F0XCbiDJB6
	 ktgrUgecOoZGSeKDZ6vsaGPzApXvN+nsljHHx8ldBcp30T2OHSecnlFDQWa45Df/rA2IV
	 z5nC3610MtPzGq6tGOZp1WnE1e8TVQ3fz1hWlh8TQPeTDomwG0BxsiKp4u4tbioLjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANegAmoi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DEB606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 12:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANegAmoi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A63B1F000D9;
	Tue, 29 Dec 2026 12:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548661;
	bh=0dBVrB8omoUR8lIFdqz1jnnS5x37MDYqlZ1O9+6fm5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ANegAmoisEGX/ooGttQ3kvm62vdjMPb+4dviIoZHxXMG09brOEE5RanGhQkUVtcBe
	 umc/ppkoXHbZj8QorgAWSO/XCoxoedQ7kbBaMZt1EHLbHpDslaZjcMcqKqYSPFc74S
	 a43RPl5lq/iRJ4mw46YUR8Roj9dBAGJDTqNUUTZdfBhQGRfyf428DQsD0m7FnidG3B
	 TSaShXvfuBdvpfn+pUGOwuSScTlFNpfcVTaZWX5WfGc4lMrfyeyukRoJbc0n5xW5tb
	 mWk5stygBc7rfyY22EuP5OZZyoxeiSZQ673VZ5zp86BlodSY4VIVm8/5zPbYzokB1e
	 6zyOmP1gnP/Rg==
Message-ID: <sashiko-outbox-291540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/siw: Associate QP and CEP under the QP
 state lock in siw_connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229-siw-cep-v1-1-262b4b17ced0@akamai.com>
References: <20261229-siw-cep-v1-1-262b4b17ced0@akamai.com>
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
Date: Tue, 29 Dec 2026 12:51:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/siw: lock-order inversion deadlock in siw_connect() error
  path
--

commit 63b67019bd6dee55e5502a3e2acaf8077d9875be
Author: Arad Cohen <arcohen@akamai.com>

RDMA/siw: Associate QP and CEP under the QP state lock in siw_connect

This commit takes qp->state_lock when associating qp->cep in siw_connect()
and when clearing it on the error path, only dropping the cep reference if
qp->cep still points to cep.  It also skips siw_socket_disassoc() on the
error path when cep->sock was not yet set.

> diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/s=
iw/siw_cm.c
> index 0fe1d16f291cd..f99bc7c33caad 100644
> --- a/drivers/infiniband/sw/siw/siw_cm.c
> +++ b/drivers/infiniband/sw/siw/siw_cm.c
> @@ -1483,16 +1483,23 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm=
_conn_param *params)
>  	}
>  	siw_cep_set_inuse(cep);
> =20
> -	/* Associate QP with CEP */
> -	siw_cep_get(cep);
> -	qp->cep =3D cep;
> -
>  	/* siw_qp_get(qp) already done by QP lookup */
>  	cep->qp =3D qp;
> =20
>  	id->add_ref(id);
>  	cep->cm_id =3D id;
> =20
> +	/* Associate QP with CEP */
> +	down_write(&qp->state_lock);
> +	if (qp->attrs.state > SIW_QP_STATE_RTR) {
> +		up_write(&qp->state_lock);
> +		rv =3D -EINVAL;
> +		goto error;
> +	}
> +	siw_cep_get(cep);
> +	qp->cep =3D cep;
> +	up_write(&qp->state_lock);
> +
>  	/*
>  	 * 4: Allocate a sufficient number of work elements
>  	 * to allow concurrent handling of local + peer close
> @@ -1578,7 +1585,9 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_c=
onn_param *params)
>  	siw_dbg(id->device, "failed: %d\n", rv);
> =20
>  	if (cep) {
> -		siw_socket_disassoc(s);
> +		/* Not yet associated if we failed before siw_cep_socket_assoc(). */
> +		if (cep->sock)
> +			siw_socket_disassoc(s);
>  		sock_release(s);
> =20
>  		cep->qp =3D NULL;
> @@ -1586,8 +1595,16 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_=
conn_param *params)
>  		cep->cm_id =3D NULL;
>  		id->rem_ref(id);
> =20
> -		qp->cep =3D NULL;
> -		siw_cep_put(cep);
> +		/*
> +		 * A concurrent QP state change may already have dropped
> +		 * the association.
> +		 */
> +		down_write(&qp->state_lock);
> +		if (qp->cep =3D=3D cep) {
> +			qp->cep =3D NULL;
> +			siw_cep_put(cep);
> +		}
> +		up_write(&qp->state_lock);
> =20
>  		cep->state =3D SIW_EPSTATE_CLOSED;
> =20

[Severity: High]
Can taking qp->state_lock while holding cep->in_use cause an ABBA deadlock?

The normal lock order in siw is qp->state_lock before cep->in_use, as in
siw_verbs_modify_qp() -> siw_qp_modify() -> siw_qp_cm_drop().  Here
siw_connect() holds cep->in_use from siw_cep_set_inuse() until
siw_cep_set_free_and_put(), inverting that order on the error path.

CPU0                              CPU1
----                              ----
siw_cep_set_inuse(cep2)
                                  down_write(&qp->state_lock)
                                  siw_cep_set_inuse(cep2)
down_write(&qp->state_lock)

 *** DEADLOCK ***

CPU0: siw_connect() [error path]
CPU1: siw_verbs_modify_qp() -> siw_qp_modify() -> siw_qp_cm_drop()

An unprivileged user can hit this via /dev/infiniband/rdma_cm because
cma_connect_iw() forwards conn_param->qp_num when id_priv->id.qp is NULL
and siw_connect() does not check whether qp->cep is already set.

A first siw_connect() binds cep1 while qp stays IDLE.  A second
siw_connect() overwrites qp->cep with cep2 and then fails in
siw_send_mpareqrep() after a peer TCP reset, entering the error path with
cep2->in_use still held.

Meanwhile siw_proc_mpareply() on cep1 moves qp to SIW_QP_STATE_RTS without
checking qp->cep =3D=3D cep1, leaving qp in RTS with qp->cep =3D=3D cep2.  A
concurrent siw_verbs_modify_qp() to ERROR then blocks unkillably in
siw_cep_set_inuse(cep2), wedging both threads and the QP permanently.

Releasing cep->in_use while keeping a cep reference before taking
qp->state_lock on the error path, and rejecting a non-NULL qp->cep when
associating the QP, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-siw-cep-v1=
-1-262b4b17ced0@akamai.com?part=3D1
