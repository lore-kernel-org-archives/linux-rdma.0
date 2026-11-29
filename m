Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795931267;
	b=QLq/vPdQCsSdaSmlR9aRYDRi1XYgZJ5bs86nvmZwwERdtcpBZV9DeiAoi+tQt/4qNoDg
	 H4kGFI8ayP3dQV7OKoNwAX/OHqaPvHr/xWDO41PKcJVzobWMIu779QZaVq5sfyi/EXy1M
	 1EF5p5wh0sVkefDV/RwwHUphZ0Z+fGjXKcVLe2iQTmBNHeRLoPESYSUuirvzXSH2DtIHW
	 DE1PTbnhFl8ghuMh0TrhCaQ0VmI7gEh9iM34DlQUvQ5X/Hz2qoIqmYA0CFJ6TRu/rBU8h
	 nfb8uS85LdIAay58CBERvjKUgnuyVgzB3H9NzugeIlb9GwB9TCaNzz98HxX7eXrTvEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
	b=hHfi7QfJhU+e0TbgH70aY9reKqxJEqzMao2Qf1Zf0c38vvgBTxCtlYKVU7cIyEExRa5o
	 G+aj4+6OmErSI1RfHQ1rC7Sy7jvB4JM2r4djnxEXEo/u4AfFKHvDmqGwFNOsrYGOHMJPP
	 QdUe9Mni8vDfgCTikiT1g3q7fB0Uv48JJtj3R636GklmIr/9uyg9JB0ssyEmrw9HaU1XC
	 1IhBx9NJNzJowYV/87cVsMCbDM7/xjmgSSP7gMM6t6UjclFf6PMm+q636vZRZ80mw56b5
	 ygFLls2lYl+2Rkdn8SLbHYfe3bRyT+PIaDg3uR0x7vT8L3X5QIhgcju2yMLuWMiVs8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9697606A324
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 05:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9697606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae2ab35d82so75567601fa.0
        for <linux-rdma@vger.kernel.org>; Sat, 28 Nov 2026 21:47:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795931265; cv=none;
        d=google.com; s=arc-20260327;
        b=krbfQNjLO9M1+OxxI18+93XMo8AP444JNHF+4QeyRLSXwHvf79P1KID3W9UyfQhuJw
         xlskIjmpyvgtPxTY3mxiL0LyUJVBlZvE4J7oyIwjL8y81fuMd99aiIMi+O6V3Fn0DM6X
         1LggTSEfuLPt2NSqY6vZMoqfWiBE3linJy4fi1fINfcsdt57OkhHfS0tIYqD8pWcVD82
         w9aoIDsQDnNW1sAd5OXrBoJmrEnSsQpdjlZxFb4P4KsTO8cEbkaNYzMb8nQGTmBaE0st
         pbHdJPodyXyGIlyxNQv0JMzztnQyBfB3e93I6+31h+zx2B5wD3vNZMiLijnPEULrePOL
         MtNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        fh=ZYNTGvGeTbfg73OMZWVHvg/QQC2JjdmvIjst5GB4eLc=;
        b=GdBuJqFv5tMk5H/T5NOu4weO8tcSAIzbxdZX2OZFV/KVh1Z25hS9RfcIztsOtpey/N
         AUZAOaS/M7z8EcstrtVT9zJFJ/zoyuchcfoaxIyLRWqEt8nJblw/Qf4zXoclzTPAIA5s
         7aCfNaKAg/cmwy6hbdYgaj1tUcL5prftecxF/zCp1yU7y6e0aC6cqAfiawxZ56BzJg6T
         TUKNI8WspOVIa1MINZzs5yW4CtTQZ2ZbPrgM5sPutZSxq+niuk/GASzADpxye3v3Sad0
         IR+xkIbKLyQqYnN+ejDWZ4qj2pd6322mBUPS5U0p/Cwdb6EDOlY4GcllJ/Sk6mSrJL0J
         jZkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795931265; x=1796536065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=Q50JlRyQNlPjkoBfY3g+tcaPqOsYEoIu11ZcoJnVruJQ8PLyypI89bD2/0VmIGjSZ+
         d+vPuuyF+FCz1gLfZuvo6RnCFa/dtBRVhV3M9+00xlDS9Rx3KrJk6L9DZj3mJeEkqYNI
         41CNcGjA9QDJccJnd+LXOe2qlRk17obZ4+IeHBZpIS/EmVNa7RrMcULAQ0SUvYQMt1a1
         MdnjEmqKgWS0kRX8mWHJzEQaFarziMZT1TZmkj0iuuFli3Q1g3kKF4GCcQfQqSgXH6Pp
         6rTTqR6MF8m2XE2AIypVCrbDf5JMdOWSiEw8Pf2lxMHFtfHiDG8ycyYx6V2wLhYf4S3h
         6/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931265; x=1796536065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=BX0EKao37KXtY6UiH6F6kragdVd9UYNYqkIFa7mN0Sv5kXiSMvXV74Hr78cWQUFS03
         Z7aIMrF2ooT+Wzvd5VzMUEVX0QmrhYpl2vyxvnNGWGcd0DX2P8gT7QcfiguUmC31Kooh
         mzJG3JJMrY1UL6jT7IVumQv1Sq13QSA4E1E7FvCTChOusLhW4+JA3iiG7K+8ZHazpjUV
         M240JouPJmFDZMF/OOsOkfB8bguT12TwaUtQw8jwkHqwgDagyeLINFrxM5TtRJFAeRBA
         NhCYeHk2qk60ANzsn7AkzHIza+Y+97Fj6upxBuQdRwBEmoRTMHJfOQNcPkaZbjdr1ZOU
         3/8w==
X-Forwarded-Encrypted: i=1; AL+hErFqOIQH135bvwsvvpJ1vFd2AA2Y+M5uPATK9GdZnK9O66sU3tPyRxR8qAGR5ph9VwzkjhjdB88QO0ZF@vger.kernel.org
X-Gm-Message-State: APuU4Z+xrG2Vi5OwBNswX7qSU+kwk6DZF4oc9YNGAUgnmiVrvxz+aPMm
	/mcrHBXnUBJlBePuxXef6GWB6sirp8fTwPhFdD7WaBprbXDHXMNOIubhqzwrTFySI4H+FO0K51d
	9jhGPi0pCiYiIP0gi20vblRXC1y+OyWM=
X-Gm-Gg: AZFdTZcL//oi0FPY2VnNexxRJQjT3n1425gCIWw9MgLB/JqvYZKBScUCRrf/u8kjrbi
	bcmf9Z7Ibhog6wJPra0tF+mIfHwKT1gbtFOqzR5n/Xg6LGfD0/sFRRtXGl5zpbxk00mtMp+RzT7
	xFTjG+qt8r1wh9sMQActbsh6RkjZHxcdkrCVdKlPYAL0Ck/F5Lze4MHVC35tepfIP+cWrtF2SqI
	oBTFaU2Bwi541rkFsw1Aa2EW4Xr4zB5pnIQM1m0oDBJfXPb7uXVgu47FFbzXyFoFR6MMoVCRBYn
	sfwxt1d2/xCPP4gYAwD9DiJCoWet8C3mUpkfa69ylQFmFzELNhxd/JMv+7awGlJDPzvWCl+zwc5
	fex00TaGjuCn0aqbxHrBXVS4wKJCyxYa6LmAjTAq+w+8lamI3gt0QfmIEDd4wjf+7SWg41hvMMF
	c5Uug0klaH00BOULEKY8D15ZJkDLQVoufwbIuAr97sNZVjx5ezFcY=
X-Received: by 2002:a05:6512:a819:20b0:5bf:d551:8c71 with SMTP id
 2adb3069b0e04-5c1bc7d15a5mr5227757e87.18.1795931264662; Sat, 28 Nov 2026
 21:47:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145715.70868-3-tianx@yunsilicon.com>
In-Reply-To: <20261126145715.70868-3-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 13:47:06 +0800
X-Gm-Features: Aa3M54pIokJMPWqJQfmbzfsXlBS-_V-Y_QEHwD9LEyjTxC6osLomoLScWJ79mec
Message-ID: <CAL+tcoC+ggpjnOfSDrDVGhWwvMU4uGum8S2cM1YTgSC=uNYzig@mail.gmail.com>
Subject: Re: [PATCH v2 02/11] net/xsc: add doorbell and cmdq MMIO accessors
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wr=
ote:
>
> Provide doorbell writers and cmdq register accessors operating at
> fixed offsets in the compressed-BAR register window.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h |  15 ++
>  .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   2 +-
>  .../ethernet/yunsilicon/xsc/pci/doorbell.c    | 148 ++++++++++++++++++
>  3 files changed, 164 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index 2d0eda8a2..9580d89a1 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -32,4 +32,19 @@ struct xsc_core_device {
>         int                     bar_num;
>  };
>
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d);
> +void xsc_update_rx_db(struct xsc_core_device *xdev, u32 rqn, u32 next_pi=
d);
> +void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid, u8 =
solicited);
> +void xsc_update_cq_ci(struct xsc_core_device *xdev, u32 cqn, u32 next_ci=
d);
> +void xsc_update_eq_ci(struct xsc_core_device *xdev, u32 eqn, u32 next_ci=
d, u8 arm);
> +void xsc_update_cmdq_req_pid(struct xsc_core_device *xdev, u32 req_pid);
> +void xsc_update_cmdq_rsp_cid(struct xsc_core_device *xdev, u32 rsp_cid);
> +u32 xsc_get_cmdq_req_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_cid(struct xsc_core_device *xdev);
> +void xsc_set_cmdq_req_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +void xsc_set_cmdq_rsp_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +u32 xsc_read_cmdq_err_status(struct xsc_core_device *xdev);
> +void xsc_clear_cmdq_err_status(struct xsc_core_device *xdev, u32 status)=
;
> +
>  #endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/Makefile
> index c163aa950..4a08b92cd 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> @@ -6,4 +6,4 @@ ccflags-y +=3D -I$(srctree)/drivers/net/ethernet/yunsilic=
on/xsc
>
>  obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc_pci.o
>
> -xsc_pci-y :=3D main.o
> +xsc_pci-y :=3D main.o doorbell.o
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/drivers=
/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> new file mode 100644
> index 000000000..5bd64be67
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> @@ -0,0 +1,148 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (C) 2024 - 2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#include <linux/kernel.h>
> +#include <linux/pci.h>
> +
> +#include "common/xsc_core.h"
> +#include "common/xsc_reg.h"
> +
> +/* doorbell words */
> +#define XSC_TX_DB_DATA0_NEXT_PID_MASK  GENMASK(15, 0)
> +#define XSC_TX_DB_DATA0_QP_ID_MASK     GENMASK(30, 16)
> +#define XSC_RX_DB_DATA0_NEXT_PID_MASK  GENMASK(12, 0)
> +#define XSC_RX_DB_DATA0_QP_ID_MASK     GENMASK(27, 13)
> +#define XSC_CQ_DB_DATA0_NEXT_CID_MASK  GENMASK(15, 0)
> +#define XSC_CQ_DB_DATA0_CQ_ID_MASK     GENMASK(30, 16)
> +#define XSC_CQ_DB_DATA0_ARM            BIT(31)
> +#define XSC_EQ_DB_DATA0_NEXT_CID_MASK  GENMASK(10, 0)
> +#define XSC_EQ_DB_DATA0_EQ_ID_MASK     GENMASK(21, 11)
> +#define XSC_EQ_DB_DATA0_ARM            BIT(22)
> +
> +static u32 xsc_read32(void __iomem *bar, u32 off)
> +{
> +       return readl(bar + off);
> +}
> +
> +static void xsc_write32(void __iomem *bar, u32 off, u32 val)
> +{
> +       writel(val, bar + off);
> +}
> +
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d)
> +{
> +       u32 db =3D FIELD_PREP(XSC_TX_DB_DATA0_NEXT_PID_MASK, next_pid) |
> +                FIELD_PREP(XSC_TX_DB_DATA0_QP_ID_MASK, sqn);
> +
> +       /* Make sure that descriptors are written before
> +        * updating doorbell record and ringing the doorbell
> +        */
> +       wmb();
> +
> +       writel(db, xdev->bar + TX_DB_FUNC_MEM_ADDR);

writel() already guarantees that prior memory writes are complete
before the MMIO store. Please see Documentation/memory-barriers.txt,
"readX(), writeX()" rule 3:

        3. A writeX() by a CPU thread to the peripheral will first wait for=
 the
           completion of all prior writes to memory either issued by, or
           propagated to, the same thread. This ensures that writes by the =
CPU
           to an outbound DMA buffer allocated by dma_alloc_coherent() will=
 be
           visible to a DMA engine when the CPU writes to its MMIO control
           register to trigger the transfer.

So I don't see the reason for keeping wmb() when using writel()?
idpf_rx_buf_hw_update() is a good example.

Thanks,
Jason
