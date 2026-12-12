Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057925;
	b=KkNSdiRXql+sTbhyr2LP06gjCSFNESFmoSzmYSi4TYk6sJYdCkV+I/mvkfg5Hq9oDjfX
	 y56Ty+0n5RnMOuyOmwkwhtDz4p7kMfZG2H9IOvLcnA+waqR9uv5XBJuNA7Z1v9GoHJFYS
	 Ze0NlPcdzWEgVG4fVu3REGTujV+yKfjzMVXHQp1pINLLF/t9sYKUToYSwBZYeZwUTb1gF
	 IFjciT136ZXOqXlbVdzy43S/tIE74QndXTSoOkwOwkPANnQ/HvxrzlvdjZRJ7VKhCaK55
	 M7XK98Nat/pTFpTkNJJ6A0QsWa75Bo7t2kalZfnAXrynQRWtHwceyVxc5eMAWjeTgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q5IswF/5UrA8ftaQQDqQUB8X6tyGcqZePEE/xBXteII=;
	b=nI7DBaQnFvrmjhoEaUEdZ2aP2AUdWMtwvv/0G0+cxeatVImNbh0ME4r4iO6gCHCgm7DM
	 ESaAHrt3iUiOhB4GySXTe0l/qtamrDO0QkBk719053RMlPKVlSbwNtRqWlDeSWLq2vHmz
	 lS0sNrn6wVlQFqo8vPenH/jOawnHx6WFtQEGDI0duP0QAFTP4RBqfmP+RlweHcEKPmIpE
	 N3QOt5fmgcV50Ji11qNZDnPC3i2sY1t6S+gaH8P5hND6/vp2rp+foFDuaEYqMvR0K1Wa1
	 ReYn+94LWrEQavYgg+Gl4qL5o2iNwZamwVkhvBXmwMo+EA0xIYnz7MAiILjvHlKeZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPameSSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA8D606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 06:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPameSSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E26BC1F00936;
	Sat, 12 Dec 2026 06:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057925;
	bh=Q5IswF/5UrA8ftaQQDqQUB8X6tyGcqZePEE/xBXteII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WPameSSkTIQKGsNAdS4fwvSbxzAQoV7usOH7OSJvnTTrpta2Tf5rlnCqRrcMCfYMF
	 rInPmSl4F6APa9AIPDPPnHc8BO1/AUYGGMG/UkQxiY25sHcaJSOZJj3iLPycHtstIn
	 rKivy93J48nnfe2M4TQF2d1IIRaue3Dv8XAT9KYqprlPhFQw+5o1xKtla6RKe+3nAx
	 YM59QFQ+rEyODPRG6mDu3k5AcvAQwD92Mt8P1LApgehuuJ95YEYaDGlKSQB19Mzd0o
	 gZ6MNC3g/Ta/Gf9JBla7UGr68jPckmZ/mtfTU18m/F3gHAQcFBDtjltqw+pmndXGwz
	 iHTQY4PjYTDww==
Message-ID: <sashiko-outbox-265130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y 1/2] xprtrdma: Fix ep kref imbalance on
 ADDR_CHANGE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-rdma@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-rdma-bond-61-v1-1-8ef750bfa8b9@certik.com>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
 <20261211-rdma-bond-61-v1-1-8ef750bfa8b9@certik.com>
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
Date: Sat, 12 Dec 2026 06:45:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xprtrdma: ADDR_CHANGE breaks 6.1.y DEVICE_REMOVAL ep kref put
--

commit 04c7b7fccd78f9e2d594953ff03b53d6f2f9828e
Author: Chris Mason <clm@meta.com>

xprtrdma: Fix ep kref imbalance on ADDR_CHANGE

This backport updates the RDMA_CM_EVENT_ADDR_CHANGE handler in
rpcrdma_cm_event_handler() to dispatch on the prior re_connect_status
via xchg(), avoiding an unbalanced rpcrdma_ep_put() before
RDMA_CM_EVENT_ESTABLISHED while leaving the 6.1.y
RDMA_CM_EVENT_DEVICE_REMOVAL handler intact.

> diff --git a/net/sunrpc/xprtrdma/verbs.c b/net/sunrpc/xprtrdma/verbs.c
> index 650798c02c1ea..056c3c7f6efe8 100644
> --- a/net/sunrpc/xprtrdma/verbs.c
> +++ b/net/sunrpc/xprtrdma/verbs.c
> @@ -256,8 +256,17 @@ rpcrdma_cm_event_handler(struct rdma_cm_id *id, stru=
ct rdma_cm_event *event)
>  		}
>  		return 0;
>  	case RDMA_CM_EVENT_ADDR_CHANGE:
> -		ep->re_connect_status =3D -ENODEV;
> -		goto disconnected;
> +		switch (xchg(&ep->re_connect_status, -ENODEV)) {
> +		case 0:
> +			goto wake_connect_worker;
> +		case 1:
> +			/* The later DISCONNECTED event balances the
> +			 * ESTABLISHED get; do not put here.
> +			 */
> +			rpcrdma_force_disconnect(ep);
> +			return 0;
> +		}
> +		return 0;
>  	case RDMA_CM_EVENT_ESTABLISHED:
>  		rpcrdma_ep_get(ep);
>  		ep->re_connect_status =3D 1;

[Severity: High]
Can this leak ep and deadlock RDMA device removal if
RDMA_CM_EVENT_DEVICE_REMOVAL arrives after RDMA_CM_EVENT_ADDR_CHANGE
and before RDMA_CM_EVENT_DISCONNECTED?

After RDMA_CM_EVENT_ESTABLISHED (ep->re_kref =3D=3D 3,
ep->re_connect_status =3D=3D 1), RDMA_CM_EVENT_ADDR_CHANGE overwrites
ep->re_connect_status with -ENODEV and defers the ESTABLISHED
rpcrdma_ep_put(ep) to a later RDMA_CM_EVENT_DISCONNECTED event.

In 6.1.y, RDMA_CM_EVENT_DEVICE_REMOVAL still drops that reference only
when re_connect_status was 1:

net/sunrpc/xprtrdma/verbs.c:rpcrdma_cm_event_handler() {
	...
	case RDMA_CM_EVENT_DEVICE_REMOVAL:
		pr_info("rpcrdma: removing device %s for %pISpc\n",
			ep->re_id->device->name, sap);
		switch (xchg(&ep->re_connect_status, -ENODEV)) {
		case 0: goto wake_connect_worker;
		case 1: goto disconnected;
		}
		return 0;
}

When RDMA device removal happens while disconnect is in flight (for
example, bonding failover followed by device unbind),
cma_send_device_removal_put() sets id_priv->state to
RDMA_CM_DEVICE_REMOVAL before invoking the handler.

Once in that state, cma_ib_handler() and cma_iw_handler() drop further
disconnect events, so RDMA_CM_EVENT_DISCONNECTED never arrives.

Because RDMA_CM_EVENT_DEVICE_REMOVAL sees -ENODEV instead of 1, it
skips the disconnected label and returns 0 without rpcrdma_ep_put(ep).

rpcrdma_xprt_disconnect() then leaves ep->re_kref at 1 and skips
rdma_destroy_id(id), leaking ep and blocking cma_process_remove()
forever in wait_for_completion(&cma_dev->comp).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rdma-bond-=
61-v1-0-8ef750bfa8b9@certik.com?part=3D1
