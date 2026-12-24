Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121948;
	b=hmRAfheu5ZJC78kriVcphRf31Y1akBCqI4nZ/DKUlNis4ZcjvTR6D9jqky9f/H3740UX
	 Fm+junnaJmAdw21nRdG0IyRKa9uq75CwNcfqDCdtIAYi4x+n7KNODNvhxFDlZMa6craef
	 4Vm5Jdhp85pIghHc58wlocCYIOukuNDWia0srhYGqWIWqI+VD7XczqCgSDUMeuIeVCARb
	 Y6xRcGIJJq8FtQrifIPr4vmNNlGTVyK4aDz+i90G09LlE+Zg22bgaj/Byx6YGQ3rdclM+
	 kHQQTNQpxC0jKVmL6TrXPw7w2/PjWN2MQNLbtkqLmXHCrdQvbnzFFBSMgpFLxCRBiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121948;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=VYsjdVLUafbsxg+yEGQ+XUP5zzpx2COw7bIcVozximQ=;
	b=EdgO0wMH0QQmNdulqdOeZmdegtSEIM7USPnosgsr1oyegIFudsP+rehs/Sfi1NzaqktE
	 njInU/T4Q3/Rb0GLTOpADPPNHpahEcmMqKZmlofdbBhtAQlT2usrGsMfhiEddLL4GfH7J
	 sGxVp9/vu7YvR983fA2SamHn6qtvKow0CimGMc6zAk8GNbfeqBQvrV5dvU71qxNPTRW5U
	 ZtsdEHKjbtJdJaen0ID4Sl8GhCgCDeL2vVYY/4t5JvdqJzHl846OcBx+z7bumj/NLEtk/
	 sjNW8jAAgTBzcoPYWXgiepZJSh1swv5w42wy9NxtiORQQ9qYWnqFvc4xmykOSHE31gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PhnCGNWa;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC13606A339;
	Thu, 24 Dec 2026 14:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC13606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PhnCGNWa
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722467dc8;
	Thu, 24 Dec 2026 22:19:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: leon@kernel.org
Cc: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] IB/hfi1: Fix potential leaks in IPoIB TX queue initialization
Date: Thu, 24 Dec 2026 22:19:02 +0800
Message-ID: <20261224141902.1265744-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261122150246.GF14811@unreal>
References: <20261111-e5624093d6-rdma-hfi1@mail.sdu.edu.cn> <20261115135524.GE42525@unreal> <APgA2ADdLAK4Fr01jTNuVqo3.3.1795092279897.Hmail.202321181@mail.sdu.edu.cn> <20261122150246.GF14811@unreal>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b706703a1kunmc0e54bd81d69e6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0MYVkkdHxhDQh1CQxpNHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=PhnCGNWan4jGSzGwB+d/Vk/qvHSEiTjtvZ2lqECokvnXEB9ZPdVXUeOWZeK5lqBNkyCTIkeryYh22bJwvnMtfu1EsY+yaRX2DZZnb5S+LPH4cyhalYwYmsR9cD3fBD1+r71BtI9NgMQw4Zcw5ir9p5NPFSK7OoKE83hzgA6tF44=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=VYsjdVLUafbsxg+yEGQ+XUP5zzpx2COw7bIcVozximQ=;
	h=date:mime-version:subject:message-id:from;

Hi Leon,

On Sun, Nov 22, 2026 at 05:02:46PM +0200, Leon Romanovsky wrote:
> I think that this will fix it.
>
> diff --git a/drivers/infiniband/hw/hfi1/ipoib_tx.c b/drivers/infiniband/hw/hfi1/ipoib_tx.c
> index 8b9cc55db59d8..23c06d86b2921 100644
> --- a/drivers/infiniband/hw/hfi1/ipoib_tx.c
> +++ b/drivers/infiniband/hw/hfi1/ipoib_tx.c
> @@ -752,7 +752,7 @@ int hfi1_ipoib_txreq_init(struct hfi1_ipoib_dev_priv *priv)
>         return 0;
>
>  free_txqs:
> -       for (i--; i >= 0; i--) {
> +       for (i; i >= 0; i--) {
>                 struct hfi1_ipoib_txq *txq = &priv->txqs[i];
>
>                 netif_napi_del(&txq->napi);

I have sent a v2 along those lines: it starts the free_txqs loop at the
current index i, moves netif_napi_add_tx() ahead of the ring allocation
so netif_napi_del() is always valid for queue i, and skips the sdma_hdr
loop when tx_ring->items is NULL.

Best regards,
Guangshuo
