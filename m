Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900266;
	b=K+sL7N5A7fom74OPprQ69kMGy43DuoTeTq2Sg5nMG+ttrPmXsH3F01c3Jq8/1e6XHgko
	 DZStydu73G3ulvePlDCbykaCv7KtOqZ5wbbF5ttfaAAR74bSmO5wvC42OoDF+tQcdnVbv
	 qr3qDk0dSk1btKxMSW1qyaS+8muICo0cP/pAoVur83qWF9Q1bHXnSdEqGVlGqVbN1Gxe7
	 E/Uq0BlptaAwUTCZ/aodntpxyhQ8OKDFPP9yShSbHlIXlgzczew97DWCjrP64pHd6EXMj
	 Gi/mnIPilLBoPLXlOL63naWml77n+rR1dZyp+ico9T0kSfqt0YgVz1ybpMjreRrBthw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
	b=dBi22p5+Q+gJGvCcMb2/KWshe2XsLz/WczKIm+14EVEa9ul7OnU6ipfgeztKcPXrQU3a
	 S41KUeAIpzSSzmp0Cmac3X/Zg3OQbjEa0hLU5thFZ3OPTamPzWFSENIw8nGrtZWfCDl2a
	 YiqH0cYxyNRCRzLBZ1XpjJ48kySyUFeMfK6CMCLsJAwPLWTZHjqdAlo88QpGELQaDDoK2
	 4hYuhE4kGtC1PLlYQLncOoDqOgQo2zudzYIdDDa7QM/VlNK2ga80/0G57eB2lRglEAS/j
	 cq0IEIvMnp9cfuxjjPBFI2bE44eF8YxuAI0UuSo2ZFsS8J1e/65uU43TfKmJsCWYeDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665F0606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a41f145599so117096f8f.0
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 02:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900265; cv=none;
        d=google.com; s=arc-20260327;
        b=diQCr0AD+t0eyO4nIfmkC6U811Manhq5pNXwMPAL8N2GmH/5XxU0qb8P2tKIb+GHby
         f8SeP8kCyLEcQmep/Yotcuq+y/JaVL1fmSE160toXoAcDhRmQVwP5pQhyaFTqfma/0gA
         we+XnZVJ0NpF8MKKk3jtUiVW1IL4Kn6lNjasQcmx0Q3ys9sbGV8b3sse9I1JkzoUjpOR
         Xj5vHPtCo/FqnVF1gzgUeosZwk25vvLHbLlf5JsccD0/muKoZ1/WKG8jx79alHs1RFwq
         +I2gVG/RNyLG19ayhukCoQDY1qRN97dNBQxJ8KqB36BBZNporc/BIpvr6T3UDMqtfaFI
         FVKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        fh=OoL4yN2UDN58LivH7zjjCBkakePjS+EQf06F6je8eV0=;
        b=IFsZmbC0MAUdaqQ/9PGh/lj772TuTbRg04O6ujL8s4gQaQ3+gDxucy9RjuQ2kj8O6i
         GWGpGASr1ARTbIH2bjjvQIPM0NAKHlxiXTbC/xmo6KyB2qw5Hq6y5MfdXBvgYOxUVfon
         FdVCFSKPukrMuWmPhu62pu87VHQjJFl6cPU11mk0Ivx+AsgqcbmAAJzv6z7HkyxHdgn5
         cRXzuZv/6ODNxdlc8xZVFZbD3om5N5TJHTuae8TITw+/ux6dzenPUiUtuGLWLU8SPlXt
         ZHCs5nrpWpD4xn37RHkLLfFiZifMoUsR+MqKVeLLZog6HQNR+tSGzPrdm/9gjyqUXkFZ
         2Rgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900265; x=1797505065; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=EMdfBZ5FEFw98cXN//F8krDJgy3UkoQ2s58nU6urX9IFg+l/NlQ1GZ76suF5R85ynG
         3xMTgoQUmH2KC7HRH2V5RzZP3dGHsEUJpRxvwZbIhtZUaj19absM/uu/BlS0QoCuo2ro
         mOZdlZ0zEAeRSMoGXMnvzOzVFXnBBa3cCgdkwKx7XuzbVxvLIoVQc9BZxsxNwApkA+TI
         j6Uc92N3M8Uh3daN7k5++gTsNsPmc+5FrSACiV2uG9JMp0A09PZBkZdkcx7jSD2Ub/fF
         T0VUxsx4woo2zt/iNVWqrrMvHpMhcLQoLKY2Tz7Jcjobu982m7y4mfvq/SYfPW7o33hO
         endQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900265; x=1797505065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=oPLPPWMXTyWTxuC7cRqHo1D/d/OmXBvdZ5TKZGwVir3gqvd8nwfOObIXfNqVDSlj2M
         T7ujINF5q8ioNqQ2xPEn8B/OUEbaIi41uw1r5Uwf8M0Qzvtwj4Y/9o/yFq1bDucLmjr7
         wIC7WowW3R2zPCorUzWgPPv7uNPdcuqxZAzCTmCvL+glsqJjXJ3+0yYAor+J8FFWF4vh
         m+fz8VlLDm4ajW9/gaaPUXhLK7C/KDCNHcEz7tpNuuj8v/KK6A1+vgQiBmjc6evScy6n
         95MTv8uZH9Fog3j7DL7mtglNNjloDfZWbVXzKRBMUp4A/wLhFpxRskkdGN+gg8FriDZh
         y7Gg==
X-Forwarded-Encrypted: i=1; AL+hErFg/dWnLvp54m4DdI0pMKrvf/Ghxq5XVPM9B4L6v5QtCqYz+q6fVOcMAEDdCtu87Awh10egsGderx8N@vger.kernel.org
X-Gm-Message-State: AB4q+uFrQEqREDc+KIkLcHOZ8zER7Cj8Xtwc2ast1KuXR36xIC0PCS3S
	5+xnNylW/HkZ5CcVGONu8S7PSxebNzCu7ljZ2+wu2eNGEI/yJ3xYwaux2Jb0hmDs/uh8mraWOtg
	u5wvlCruKdyvrVQ60zQKdZVGekgFyGv0=
X-Gm-Gg: AZFdTZcmD6Bu2ZBrX1mM+ZEvXvmuhp1EjnG61Eqtxn2aIpWUNGSYZia6hmzMkmQbA7e
	0J4Ah5pRNyLlSfK5mfJUzbSE2EAe4jsyiCUyUtp6PI6hRyxu7K9nRHshDJvY8UImKJJ2G4F+FsL
	7sCiqU2fdCdC6ZNGgLaonKf80tBBfciwLPsX1WXyzHvISMc9yVSyNg9MmGT/QW/Ksy5dGN3T4XG
	pEpvZRj2MDZ9QvCrUE1RTGwYO+QQK8kIuG5n+oZtjjwr9pR69jz3kmb8wYKNkEpAwRBwEpEimxg
	UDQytpd+A0h4fOtD02a31qkNsbevHfdnCw7SMtYF06tGylNMtg4gQaFelP9dR/fh/JuZEdVP++B
	78r2+qC4PQpQTNBxI5EEI5p8e4E7JDLz7etVs
X-Received: by 2002:a05:6000:4807:b0:48d:f4e6:7b2 with SMTP id
 ffacd0b85a97d-4e0f72cc03cmr7414913f8f.3.1796900264389; Thu, 10 Dec 2026
 02:57:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
 <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com> <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
In-Reply-To: <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Thu, 10 Dec 2026 18:57:31 +0800
X-Gm-Features: Aa3M54pTDhazgiUZS70aF1rOt1c2VRcEXO34bdTUoxrwJZlDso6L-7omXqLnJSk
Message-ID: <CACPoYJy90-M5hJ4aA6LB6XsEy2kDR_Tgmrm2R24J_7KiXEtqkg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside encap_tbl_lock
To: Tariq Toukan <tariqt@nvidia.com>
Cc: saeedm@nvidia.com, mbloch@nvidia.com, leon@kernel.org, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 02:39, Tariq Toukan <tariqt@nvidia.com> wrote:
>
>
>
> On 01/12/2026 19:14, Tariq Toukan wrote:
> >
> >
> > On 30/11/2026 16:02, Ziyu Zhang wrote:
> >> A post action can attach an FDB flow to an encap entry before flow
> >> setup finishes. A neighbour or FIB update can then take encap_tbl_lock
> >> and wait for init_done. For a TUN_RX flow the add path still needs the
> >> same mutex in mlx5e_attach_decap_route(), so even a successful add can
> >> block indefinitely. Parse error cleanup also needs the mutex to detach
> >> the flow.
> >>
> >> Wait on the eswitch until all flows attached to the affected entry or
> >> route are ready. Drop encap_tbl_lock while sleeping and rescan the lists
> >> under the mutex before applying the update. A waiter holds no reference
> >> to a partially initialized flow. Failed adds can therefore tear it down
> >> and wake the waiter after detach. Successful adds publish their state
> >> before waking waiters, as do flows retained for multipath retry.
> >>
> >> Process the encap entry even if no flow reference could be taken. A new
> >> flow can reuse that entry before the deleting flow detaches, so the FIB
> >> event must invalidate or rebuild its cached header.
> >
> > unrelated change?

The empty-list change came from Sashiko's v2 review [1]. I kept it
because a new flow can reuse the entry while the last flow is being
deleted. I'll split that out and handle the post-action teardown
separately too.

> >
> >> Remove post-action
> >> rules, including an extra split rule, before signalling del_hw_done so
> >> the update can release the reformat object safely.
> >>
> >
> > unrelated change?

Yes. As Jianbo pointed out, handling the extra split rule in neighbour
and FIB updates needs a separate fix. I'll take that change out of the
deadlock patch.

> >
> >> This possible bug was found by our experimental static analysis tool,
> >> which analyzes lock usage and completion-based synchronization to detect
> >> potential deadlock patterns.
> >>
> >> Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table
> >> actions")
> >> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> >> ---
> >> Changes in v3:
> >> - Drop encap_tbl_lock while waiting for flow setup in both the neighbour
> >>    and FIB update paths. Rescan after wakeup so failed adds can detach.
> >> - Update the encap entry even with an empty flow list and retire
> >>    post-action rules before signalling del_hw_done.
> >>
> >> v2: https://lore.kernel.org/r/20261126084216.26436-1-
> >> ziyuzhang201@gmail.com
> >>
> >>   .../ethernet/mellanox/mlx5/core/en/rep/tc.c   |  3 ++
> >>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  2 +-
> >>   .../mellanox/mlx5/core/en/tc_tun_encap.c      | 43 +++++++++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 +
> >>   7 files changed, 70 insertions(+), 8 deletions(-)
> >>
> >> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/
> >> drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> index e1ebc9b2d061..1522458213bf 100644
> >> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> @@ -103,6 +103,9 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
> >>       if (encap_connected == neigh_connected && ether_addr_equal(e-
> >> >h_dest, ha))
> >>           goto unlock;
> >> +    wait_event_cmd(esw->offloads.encap_flow_wait,
> >> mlx5e_encap_flows_ready(e),
> >> +               mutex_unlock(&esw->offloads.encap_tbl_lock),
> >> +               mutex_lock(&esw->offloads.encap_tbl_lock));
> >
> > How do you bound this wait?
> >
> > Today the update keeps encap_tbl_lock while it waits, so no new flow
> > can attach, and it only waits for the flows that are already in setup.
> >
> > Thanks,
> > Tariq

You're right. I dropped the lock so flows already in setup could
finish, but the rescan can pick up flows that attached in the
meantime. I'll rework this so those later arrivals can't keep the
worker waiting with RTNL held.

Thanks,
Ziyu

[1] https://lore.kernel.org/r/179577195076.3135.5834107513573731411@kernel.org

>
> pw-bot: cr
