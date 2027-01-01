Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763964;
	b=p2o3BWhImvgy7hJQ0qG54xts4hcGowzL04NmofaKGp1m2qHRL7PkTtWQfyfckXEUZ1cH
	 /YQk5sH5LqnZyDR8jsSdScOIkHfVScnyhs7MIXtW4O2xsuWzxO9SL3C0MFu8z6H4Cnksw
	 gd7jhCYMJJFFkX/VKztAcN+pubynU6ZVqnh9JnEFyC6Qq2oU+ElvW/ET5sEBwnk45o8jX
	 0ETgzlcKRf65uj3Z5kQf0mAzN0KvGr/xh43U2D/Saj6jIjPCVvjBQxHsorfTBvGVyIBk3
	 XC5/dlQsrJcZ08OXXv5wcpez/A6moX3/M3zaDETe212i1YgABVxYDLCwYKq5b5pWJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
	b=nHCi+SJ3bKKo6jFE4Gw/jUc5Kb7fR75Bku94AUU0vBCTuLNJKq9DE2fUN3Z+CieZ+N4A
	 leGtiegsb/DHyOjMOnMoAxxP7Qx2D84WPQNO+Kb3tGf13h3L2E/fS9vtje83uUJ8jSBkn
	 ZkYMOH0cSb2YjXjrHh8D1XG18hjoMUdW87vgfMKsVWcqjvIXuwYtzstzxMg3uLanKzrSv
	 8BdjT5bWBcGJAP5DI8F6zAl64i/t9WmeUpucyk2gAS4dtxkzbO+yW69qz+AgBMIH1hnyv
	 U6RJ+XgRI/o4W0sOc+B/Go9x54/1WfUE7DYcuUOikdY3PG+IbifFFT4hgBsZj8v7wQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dX2gzoCp;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658E8606A685
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 00:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658E8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dX2gzoCp
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94d50bd21f9so1578513785a.1
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 16:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798763963; x=1799368763; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
        b=dX2gzoCphKZQ+XLIo7inpsbf97ijaqv61bK7DaOCuIpAi6HilGaT+um7vNzmGxgJv+
         75o5nwJDwfpqAueno2R5AdiwkeDtvoQ/bhOhDs0FTQFJMj8SPqU2MKLhWwOK2WXtvTka
         SFef2bJ4Gd4m8MTSN+b3OHZxii3MPF565FIfy07xmPxZACuguxO88h7EiFRkocKZVo3b
         iesdOqAYxQEeO5ZcUusPnfbPJdbGh+p5U668NVMFFgKmBgTCtT9m5UaS+owD8jjVdX7q
         OiUtNNkSp8B6udWzR1oFXkH5BqfKge0Y6G1Nh1dFodTBkMTpCxdmyt9uLovR/YXDQIT7
         ME3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763963; x=1799368763;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hszNXQPXAHjeW4VsXMiz+kYIspQA3Jl1gXIikzLP6VQ=;
        b=kKE/DJBo1pXR/yhBdAd3tkSm3vdSFRHYAwml48AJM15tTgzWofaHVnbCVIR1oQXfeZ
         WDjs8hf2NRb1HDjMaeqjDjTrDybWSarznChlHJ5TpNypibVfyOxkHmspeK5Vzmwl8I3V
         L9n6ISFhZ7WossH+D4E34IVvfLIWafMDdAZ8J0s3DY6oDwelf/HUdo0jvscuPiFLuL5b
         xbEwH1lrwDJcG7uFPmEVu656fgErflQr7y8zdbp6bXu1/wpwGop/jZK8MqbFow0p8pff
         M07MuCDlkGFXRTDz0DNMB7lI/mDnJ/jT2UDwjenyHBvTK2ATPof0gh6qC9N0wlPwU/9q
         2F2A==
X-Forwarded-Encrypted: i=1; AL+hErFVVGQR172VDr4fnSOQOCQCUzmp9T1RrG1eAV0nyd9+nCaIuSPaAMzstfBn/Ij9u5MtewJMxZ5Tlhlw@vger.kernel.org
X-Gm-Message-State: AB4q+uEmmKKUPVNupQkFdzOilIHZaIbKDGYaf4pVAeImCq4NIKgv56k8
	dXICYRIEpFOggWlSldH9zM6R3ZxOHjc/AqlVar2wYCg6C+eQV2ogLZ72VWwo93Y2rn6lsM1pYze
	MFt8rsLHkJw==
X-Received: from qknrb5.prod.google.com ([2002:a05:620a:8d05:b0:93f:1d10:d404])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:44c6:b0:949:5708:3cb1
 with SMTP id af79cd13be357-95625d1ef02mr5558570285a.0.1798763963146; Thu, 31
 Dec 2026 16:39:23 -0800 (PST)
Date: Thu, 31 Dec 2026 19:39:22 -0500
In-Reply-To: <20261228124217.1137271-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228124217.1137271-1-tariqt@nvidia.com>
Message-ID: <willemb.1f2016701d8d6@google.com>
Subject: Re: [PATCH net 0/4] net/mlx5e: TC, Fixes for flows with more than one
 flow attr
From: Willem de Bruijn <willemb@google.com>
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>, 
	Jianbo Liu <jianbol@nvidia.com>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	Mark Bloch <mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Shahar Shitrit <shshitrit@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Content-Type: text/plain; charset="utf-8"

Tariq Toukan wrote:
> Hi,
> 
> A TC flow can be offloaded as more than one flow attr: the actions
> after a sample action are in a post action attr of the flow, and
> extra_split_attr_dests() moves part of the destinations to an attr of
> its own. This series fixes bugs of such flows. They were found through
> the Sashiko review of the fixes for the re-offload of FDB flows, which
> are the next series, on top of this one.
> 
> Patch 1 sets the mod header action in extra_split_attr_dests(). The
> action that it adds sets the id that the post action rule of the split
> matches on. With no mod header action the id was not set, and the flow
> did not forward to the destinations that were moved to that rule. Its
> mod header actions were not freed either.
> 
> Patch 2 frees the mod header actions of a flow attr also when the attr
> has no mod header action. Patch 3 and the unwind of the next series
> leave them allocated on such an attr.
> 
> Patch 3 keeps the mod header actions of a sampled flow. The sample
> offload freed them, so the next offload of the flow was built without
> them.
> 
> Patch 4 rejects a flow that has encap destinations in more than one of
> its attrs. The encap entries of a flow are kept per destination index,
> and every attr counts its destinations from zero.
> 
> The bugs were reproduced on ConnectX-7 with no fault injection, two
> ports back to back, both PFs in switchdev mode with multipath LAG, on
> a kernel with KASAN, lockdep, DEBUG_LIST and kmemleak.
> 
> Regards,
> Tariq
> 
> Tariq Toukan (4):
>   net/mlx5e: TC, Set the mod header action for the extra split
>   net/mlx5e: TC, Free the mod header actions of every flow attr
>   net/mlx5e: TC, Keep the mod header actions of a sampled flow
>   net/mlx5e: TC, Reject encap destinations in more than one flow attr
> 
>  .../mellanox/mlx5/core/en/tc/act/mirred.c     | 26 +++++++++++++++++++
>  .../mellanox/mlx5/core/en/tc/sample.c         | 15 +++--------
>  .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  6 ++---
>  3 files changed, 33 insertions(+), 14 deletions(-)
> 
> 
> base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
> -- 
> 2.44.0
> 

PTAL at the Sashiko findings. They are reported as high, but I can
believe that they are all pre-existing.

Even then, you may prefer to respin and address them at the same time.
Not sure, I have not looked closely at what that would take.

