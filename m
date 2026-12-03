Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316148;
	b=C6436brr6g8cv3UkgBSfGclvawJAk8iVDj70OFG5iQdXIeWVhqoNiV/3LcB8I14ocEFo
	 14LUUNeS8zpsvDsBCjkc1MQaIFFjQZCP3GzdwsV3J1/3MecSGw7mAq8jGNUC6xMcAprqw
	 hMP4RDpWeBgc0703uA24CQd8norp6nUp8cYfVumaVs6w7vQKC5nDn2n9ModO4yZbWIGqb
	 d7ySCLxwMaX/2+bZspRaksI49struU7G2aBPpMgoCqAir765WnL+YGwoTMQnO6JQMpacw
	 OyOei+G70pmC1Z/UZg5ixP7jQ5+EnCIuHIxYPOFUAv3Qd9v1Q+LSg63wlryiE3tVaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=K1e/EVtSfPcS71UawKZu21aMF2vYvKSSnqUMi15IE10=;
	b=WXJsxVzxdifRSaZ7mvyjrKt2QKNpqCrlmUvGWQK0bvvbw2oL8PpWDgTYlbHlpccaa65V
	 v8glXG/tpyn2mFBstbQOOOBYLm6RGq3GG7wInQG5M9g4mL1zPdJCRs2Vx4GEmAZ1ZuOOb
	 KtzKSIlCNf93YKu1HgSz2zwDRwj9ISCN5Lc8LhfxCClTiatrnQF29AKOOsMACkiPLICd1
	 jAHV5mPG1WaFPkipVJws861+xf8jy43qlLWXCTGOvEVz/qyhem/eY1cs4CniD/vO7WJmj
	 pSx6fpVYOTs8G4jmrtsjlZSIME+7NO65OBsDOIeqKMhj61jwaHBIHjUVpvND9tXkLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hxe8xkj4;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A823E606A330;
	Thu,  3 Dec 2026 16:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A823E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hxe8xkj4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796316147; x=1827852147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sMhTNof6GVL6JAoQYZ2IU7qeGpAakEZgP9xALEOn4uw=;
  b=hxe8xkj4ItwOZUQiQYTAZDr3+mZYh2Sx5+dUkl7qT6vRYxM5KH0pBL4g
   qnE6Lb6X57cQGAaiMtNtmFRX+0jgns3XQzG8hMmDALtKOcRBxBGgPS1CH
   dquBJq6/i/3P1TkNEb4YgKvMfkkW0eDTD/DZqKanIQ4wTgRSkiVr1eCSs
   eJ7kLkG9XfY6hQ08A9Mu9lvGP1ujNi6Y8qexJstXOhmA5Q9zfeoS7R1kV
   nj2UWM/yZvJqcp6i1lCItRyFbONq4exZYfsUf/At8+0lgwKYCBckiOooc
   t3/iLVTL4OxqCNHXLeCRyK9aRtlmtNrCwL5Duvl7tTYP/kN2nnm8AClhT
   Q==;
X-CSE-ConnectionGUID: ZtvXDo3QTM+ot+GVPfgEXw==
X-CSE-MsgGUID: vHqA3CMrQRy27wXPUgd/qA==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="scan'208";a="234440473"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 09:42:26 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 3 Dec 2026 09:42:25 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 09:42:22 -0700
Date: Thu, 3 Dec 2026 17:42:22 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Tariq Toukan <tariqt@nvidia.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Maor Gottlieb <maorg@mellanox.com>, Mark Bloch
	<markb@mellanox.com>, Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed
	<saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Fix RoCE steering use-after-free on
 eswitch mode change
Message-ID: <20261203164222.57a5bypbtymoptfy@DEN-DL-M70577.microsemi.net>
References: <20261202122656.3434304-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261202122656.3434304-1-tariqt@nvidia.com>

> From: Dragos Tatulea <dtatulea@nvidia.com>
> 
> mlx5_rdma_disable_roce() uses roce->ft to tell whether RoCE steering was
> set up, but mlx5_rdma_disable_roce_steering() frees the table, group and
> rule without clearing the pointers. The pointers in dev->priv.roce
> survive a devlink reload.
> 
> If the next mlx5_rdma_enable_roce() returns early because the roce cap
> is now off, the next mlx5_rdma_disable_roce() passes the !roce->ft check
> and frees the stale objects a second time.
> 
> Caught on a CX-7 with KASAN when running the following sequence:
> 
>   devlink dev eswitch set pci/$PF mode switchdev
>   devlink dev eswitch set pci/$PF mode legacy
>   devlink dev param set pci/$PF name enable_roce value false cmode driverinit
>   devlink dev reload pci/$PF
>   devlink dev eswitch set pci/$PF mode switchdev
>   devlink dev eswitch set pci/$PF mode legacy
> 
> The first legacy transition frees the RoCE steering objects. After the
> reload, the roce cap is 0, so the switchdev transition creates nothing.
> The second legacy transition then hits:
> 
>   BUG: KASAN: slab-use-after-free in mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
>   Read of size 4 at addr ff11000109bd4200 by task devlink/7695
>   Call Trace:
>    mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
>    mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
>    esw_offloads_disable+0xe4/0x180 [mlx5_core]
>    mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
>    mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]
>    devlink_nl_eswitch_set_doit+0x1e5/0x4f0
>   ...
>   Freed by task 7581:
>    kfree+0x16c/0x5c0
>    mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
>    esw_offloads_disable+0xe4/0x180 [mlx5_core]
>    mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
>    mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]
> 
> The fix is simple: clear the pointers after freeing the objects so
> that mlx5_rdma_disable_roce() can return early.
> 
> Fixes: 80f09dfc237f ("net/mlx5: Eswitch, enable RoCE loopback traffic")
> Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
