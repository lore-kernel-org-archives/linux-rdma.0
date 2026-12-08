Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731905;
	b=AjJiIJSgUh3XmVhVLhxZxyTCtkpaAVxSlqTnl2lOelSrr3fMmberPG9MPEzBzDKPyJis
	 fR89hr7gxq1A1LnJj+xNydZtRdObzACiFoJfBpD8g+aX5pKlKb8HQHjEu9rCX3AFewdyT
	 AEGc5yax3XKDVedmOJmrQFNS7QxZpPl/Mrbc8/KEp8xzWEMVKBQgNTZblJfgOpXdzbJea
	 dYcXdkCanHavPlUowXwzTH3RYgaaRMSJfyNf7FuP/wPxkK7wxe4HTKzLXJ4XQ9kVEnry8
	 xWA0yHYG3ZnQsi/XQlXciReWwObFKHfhIPxxcjzX30Eb7nM0eiJRyF3kETzFslgdz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N5GwSKHrbDeyo7CpxOZgTgh3rocdRyMxkLUZGXP6VtQ=;
	b=fBrJYyR6tIEWMKJIFwepvYoofJbpSDYCse7/2nj34OSGqPIwWdeAGwcAHiCbPCwD8Fsl
	 rG+P7aeU9r/+n/iNRZlW5k8fDaxOPUiuaL15iGz/xZUJBT8xKGD022iSu+3MMXrejnuPr
	 GdD3mcVl8cjnX73aXkC3kR7+F+XTtXt+l5GYThXCJikUuDZSGTyi3W2rYF0Fw2x3gbtS6
	 gJ/qDtIq7DQ89AnYnGlSwtgiyfoGhoTwEy486qJh4P8bxUUkeDBUEpA1B72J4X5peGVN2
	 WVIq3r/AqoSUWxtbOlv9Y9P++VqRhdvIeyFKJ+8pKdzpPHhcJyPRs2wxi8EBbt8mWyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsmJmg2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4A4606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 12:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsmJmg2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664AF1F0092B;
	Tue,  8 Dec 2026 12:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731904;
	bh=N5GwSKHrbDeyo7CpxOZgTgh3rocdRyMxkLUZGXP6VtQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gsmJmg2UuFzQXP93aQ/OASKtSBO+3/m+SK8rPSZQ2sPf5K4sEP6O2dtKEV4bY3smr
	 g6yUdqJrcWCCvYG38a1NTHyH0IzDP1B66WcXbKrCHtsDt7f6rbALoZISP2ePsqy28G
	 FBN4pQN5+BXS/qdJ9QBA/TqcE8sIjuj9f+A3QuFXsEVHVLgOqH71l5CaJ3aYaQsKaF
	 Ef6FoVgnPEe5jIYWuTfDweQfsMR6ZE5072+lcB88FKWelRgxicYtjTd2NWd0/XN7Vk
	 o1BcejWJSrtrZ+GLSDJsZBxr78VWFXy8lF7xZ6UYh5oyvP2zxMEZcAuWjKhp4DSUOk
	 fZkkLkILl0YaA==
Message-ID: <sashiko-outbox-256411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-rdma@vger.kernel.org
In-Reply-To: <20261207121006.2416725-1-piyus@iiitd.ac.in>
References: <20261207121006.2416725-1-piyus@iiitd.ac.in>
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
Date: Tue, 08 Dec 2026 12:11:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/rds: clearing i_cm_id before rdma_destroy_id() can
  double-destroy cm_id
--

commit 2e28b8f4506924eb0b169e18052c9c407ebf81c2
Author: Piyus Kedia <piyus@iiitd.ac.in>

net/rds: do not leave ic->i_cm_id pointing at a freed cm_id

This commit clears ic->i_cm_id with WRITE_ONCE() before calling
rdma_destroy_id() in rds_ib_conn_path_shutdown() and on failure paths in
rds_ib_conn_path_connect(), and updates the FRMR paths to read ic->i_cm_id
once with READ_ONCE() and check for NULL.

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b974..7a79fc1b87aaa 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c

[ ... ]

> @@ -1178,7 +1187,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pat=
h *cp)
>  		if (ic->i_recvs)
>  			rds_ib_recv_clear_ring(ic);
> =20
> -		rdma_destroy_id(ic->i_cm_id);
> +		/* Clear the pointer before freeing what it points at, so a
> +		 * reader that loads it from here on sees NULL instead of a
> +		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
> +		 * and rds_ib_post_inv() read ic->i_cm_id without holding
> +		 * anything that excludes this teardown, so a reader that
> +		 * loaded it just before can still use it after the free.
> +		 */
> +		cm_id =3D ic->i_cm_id;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
> +		rdma_destroy_id(cm_id);

[Severity: Medium]
Can clearing ic->i_cm_id before rdma_destroy_id() cause a double destroy of
cm_id or a NULL pointer dereference in an in-flight RDMA CM event callback?

rds_conn_shutdown() drops cp->cp_cm_lock after setting cp->cp_state to
RDS_CONN_DISCONNECTING.  During module unload, rds_ib_exit() ->
rds_ib_destroy_nodev_conns() -> rds_conn_path_drop() overwrites cp->cp_state
to RDS_CONN_ERROR without holding cp->cp_cm_lock.

Because rds_rdma_cm_event_handler_cmn() only bails out on
RDS_CONN_DISCONNECTING, a pending RDMA_CM_EVENT_ROUTE_RESOLVED callback can
still enter rds_ib_cm_initiate_connect() while rds_ib_conn_path_shutdown()
is running.

rds_ib_cm_initiate_connect() relies on ic->i_cm_id =3D=3D cm_id to force its
return value to 0 so that rdma_cm does not destroy a cm_id owned by RDS.
Clearing ic->i_cm_id before rdma_destroy_id() acquires handler_mutex breaks
that check:

CPU0                                    CPU1
rds_ib_conn_path_shutdown()             cma_work_handler()
  ...                                     mutex_lock(&id_priv->handler_mute=
x)
                                          rds_rdma_cm_event_handler_cmn()
                                            ibic->i_cm_id =3D=3D cm_id
                                            rds_ib_cm_initiate_connect()
                                              rds_ib_setup_qp() -> -EOPNOTS=
UPP
  WRITE_ONCE(ic->i_cm_id, NULL)
  rdma_destroy_id(cm_id)
    mutex_lock(&id_priv->handler_mutex)
    (blocks)
                                              ic->i_cm_id =3D=3D cm_id is f=
alse
                                              return -EOPNOTSUPP
                                          destroy_id_handler_unlock(id_priv)
                                            kfree(id_priv)
    destroy_id_handler_unlock(id_priv)  <-- use-after-free / double free

Because rds_ib_cm_initiate_connect() now returns non-zero, cma_work_handler=
()
destroys and frees id_priv and releases handler_mutex, unblocking
rdma_destroy_id() on CPU0 to destroy the freed id_priv a second time.

If WRITE_ONCE(ic->i_cm_id, NULL) runs before rds_ib_setup_qp() reads
ic->i_cm_id->device, rds_ib_setup_qp() hits a NULL pointer dereference.  On
the same RDS_CONN_ERROR race, an RDMA_CM_EVENT_ESTABLISHED callback in
rds_ib_cm_connect_complete() also dereferences a NULL ic->i_cm_id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121006.2416=
725-1-piyus@iiitd.ac.in?part=3D1
