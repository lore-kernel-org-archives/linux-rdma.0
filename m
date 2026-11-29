Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938530;
	b=gOOKER/FYDDjWJvM2x1QkCw2ZPmbXcMNQuxOC17qOYuQBMz5wkFa4wrXkc85rR5PNUlh
	 Zd4znxc2EYjNSvmo0TP5N88cX1z2N8dskXy5nmiE54Nj9IyqKm81HnTXJUbp+PUogJBks
	 GsxiwISW5VngSW9r/yPhASil4RrZqdF16R2z03zXljHNQuEfr0tDNBOLhyunsaJBaVH+I
	 HFk8w4erZRCYt/NXTGxDYooGet2KzIcvppswavvzcKYz3NysytW12/BuuMeXAGOxbXxDA
	 fS1iU9kBdeSoZoFItbqMcPPGHqpnWrK9xrn6HADpBUUszVW4aSONAY8DHdoU+VHwKbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
	b=G22G6GsHrqkrVD62xQE4tPxMcdRJeRnNQN+6f0Xoa7ltArXLBqnNen1toOzCNg51LDDo
	 BkAXRZyWwBMJvcJGUQT7rrQjdK/f0bCHOxHpDGsIxGmlt0e1KZ2w1wBRk95/an8dIvc3J
	 apxgIz2oR1KZr/H3zpcfriE8qDAg0ekCls0w7Qc8QjEh/9b6h1+SN9fSo/DwmrJZbLYjj
	 Sn2JyHsjZN1la453cITT2/xefICnKlH+4YUG5j9PynshQhwAFR93puQcIQRDkU5dUmQ3/
	 Rsl7q4PPR7izd2jDjSyd9jrfcPlipjrpwyvjcdaIl+Y5JnWe/7xPyKW1KWxFHYcxdkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007D606A323
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 07:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9007D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so5957760e87.2
        for <linux-rdma@vger.kernel.org>; Sat, 28 Nov 2026 23:48:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795938528; cv=none;
        d=google.com; s=arc-20260327;
        b=Gk8Oq0X3H1BN9t+G/XhQCFcq41llf7iIXyZoPYun2a2rhzZffoGnihDJInwRe2giY1
         trvKvY5msh+QBipS537vcd4WMSI0BzmKf8h6Sz0BEg3Ltwzx/oKo7xAlyLf9zSmFPYL7
         iASBJgI/mPVNWfLDu9xtnLip6TtWz5qP90xeygGxhQPACKqQarvH9/ODqS8rAuwIgOa9
         LvXVtwc4ngbcWzUzfSAtIZ0li1zZbcAFrRLRvvuxbUCMf/30U37hR4ooRnuNKmnYJvsc
         az6+0/iYEGsKxoF3h7S+DJsRGdJQ3w8/foYX2E5AmN8coadJMjk/v5xzaiFqdbW74Q7h
         pvhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        fh=ZGRnbBIhL4qTjpjNd9yAShIVMhjFOwlBnMBEOTdqAjc=;
        b=AyeAOR4hwijPoOEFABPW6gG13+/UhqFk7dwaC/ADFKWF0IpTviGuSB+OdOhBXsh8c6
         fbuHS0nt37kBaZ1NOkPUb3wGQf2Jrw5R0CU3KVUv43WHM3XFes1x4yCKc7OzUaUMmotv
         IW0hx2BxtM5JwbPU6Ljp1qwwnZDHCV1gtispAJ6906/ow6WfluZNyjyo1bAvgfLpdwji
         oekTNyG/CBNS8IhK6Fh7UynWZHt75NPTaprUS5xFgTFixp5kqeIkjYLSB0V58yMhOpIO
         GGWAp9mBhzTE6j6fNrPsh5f0vnXjVQrTZP5oBdhIX8E86c855zJbCPZvgD2noNyiJwX+
         WJgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938528; x=1796543328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=cNoo6naYfg1hk4XarwLMFXXKzDn/fKV5cLVBVHGB9D3ZMHRQva0n+iya7K8F3fMVCM
         eCdl65IVTFzWM5CzrrRAV2nl4b+FnGmz8OhaMz4V2t+mbhyt1m8CnLgsx9FcMa3S485P
         PJ1BgsFm5B6vuvq9iqjUIQtLzbElyCEUelLPTpmfR3oGpxGSwUXGUk9nqESPljZkBZo1
         lraMBM5Wbhu7AKth7hH/0lWBc/Dx6wuoFqkEv1uMnMyTfu7FNLyiURbV0d4CT2qaeN2j
         DvPQwWaKuF2JnGr/GGfo0gIbwCJ51VolarUwpewnN8+6QGGNAhmBzh2x336NLv1uR4e7
         wWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938528; x=1796543328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=U98BQqA6SnSpVFZ0rv5e892CxMtC/zCBpmc+9ugDxWzzQ0pBSa3nrtRBA1hIGJRZ6i
         7N7OMSinNlEkYJvzcRIpd8LbCAtMkg1dFfuwAGfNiDrijXoN9lDi2SoCQRt8oXC0nTuT
         +RiSVNZ7EEBD4Y8FToxnO74CnGWZbsj+CQsQcls0loIb4Vi2hQgXvLfti9LVcWSLL2r/
         ZP6Yyt5x1hOczsb7CQjQ/+hBNM9bN/IBLEQPxlFJLldYx31HRfnawzNBGd+4bSIJKiuw
         LDV+mumyROf6QD0rGVzWUkdIYNh7DcvE1wtYagSDmhgvwnPBgxX6BjKjBROx+LqanTRc
         GYEg==
X-Forwarded-Encrypted: i=1; AL+hErGknvTpFKKRwcBCLtS7Nbtk5TNbviCVurXT5qjw5ie+b50vsEZeIPYIBQxniowjXqkZ+UfmE3Huzuzm@vger.kernel.org
X-Gm-Message-State: APuU4Z/nQJgeGszLeANFmPOv+CjgTICPoPfit+pP/ZoovIUz2X3UK5hO
	v54LuMV1v/a+Evhl0n7CgPc/OCKPHe08U020FQ8pwui9oiOnZ+KcxrLj99CIOsLTZ2pX22Deidy
	+WI7BwaWgrZR8oC3xH9DfaCCaRa4wbqtWP6nXmp8=
X-Gm-Gg: AZFdTZdhUx/ZZLPhoCM39pzYPcQl+evCQHC7qpkE20ctC4pdyp7H4yQ/upQPTsahyC6
	PBiR5RTXIfimkFnRQYPueuevWICIzacxbXCzhAjpTqnI43uxi1co7bgtOgE309JBrvE/e+vVRHe
	UQoBegLaZepdxkkx0jtB5dlQFRJSVc9VzStogR7fYbnKfDieIbJhXZyWvJxquyMTnnkbBqtEGQt
	2uLtxsqG++lJsjmxLYifNEn2aMapYdd90lXzkXmNXDnIH9aovB1zPP4dFiWRBVDbu18I3vz9YAB
	mWIce6yjHRKjOoteIjNG3OPgghssjUG0pU0uQJTJI47stBhTnoUEH7W6gtjYambCMW8d316+yeD
	GERAx5LDrgT73WVTlt5e+vKwMug+pProhGhbFQXesvriYfmdoS7uqBIZLgB0dTopPMnQPqevu9u
	nzEU1/Y07Pmus1wi5/YYW5IFedyhS/JZ5U7vsoICbxls5M/TdMqZz+
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr2721667e87.27.1795938527546; Sat, 28 Nov 2026
 23:48:47 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145721.70868-5-tianx@yunsilicon.com>
In-Reply-To: <20261126145721.70868-5-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 15:48:09 +0800
X-Gm-Features: Aa3M54rD4o7CTbEBrj3m1yTyoyxz7ZtryOgpbGJpkO5AHRrBDGdTQ5jSyRQJnYU
Message-ID: <CAL+tcoAZrQsDOtDwb7LT6jBi8-ZeMM+5Fr8qhw5+j9QE4cwN3w@mail.gmail.com>
Subject: Re: [PATCH v2 04/11] net/xsc: query HCA capabilities and reset function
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
> resources

Please say more than one word :)

I just saw you CC'd the kernel mailing list. Please trim it in the
next revision.

>
> Query the firmware HCA capabilities needed by the ethernet driver and
> reset the function resources during probe.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h | 18 +++++
>  .../net/ethernet/yunsilicon/xsc/pci/main.c    | 70 +++++++++++++++++++
>  2 files changed, 88 insertions(+)
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index a6f0149ed..1ffbc2daa 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -24,6 +24,18 @@
>  #define XSC_PAGE_SHIFT_4K              12
>  #define XSC_PAGE_SIZE_4K               (_AC(1, UL) << XSC_PAGE_SHIFT_4K)
>
> +struct xsc_caps {
> +       u32             max_cqes;
> +       u32             send_ds_num;
> +       u32             recv_ds_num;
> +       u8              log_max_qp_depth;
> +       u16             msix_base;
> +       u16             msix_num;
> +       u32             nic_caps;
> +};
> +
> +#define XSC_CAP_MAC_PORT_MASK                  GENMASK(15, 8)
> +
>  struct xsc_cmd;
>
>  struct xsc_core_device {
> @@ -33,6 +45,12 @@ struct xsc_core_device {
>         void __iomem            *bar;
>         int                     bar_num;
>
> +       u8                      mac_port;
> +       u8                      pcie_no;
> +       u8                      pf_id;
> +       u16                     glb_func_id;
> +
> +       struct xsc_caps         caps;
>         struct xsc_cmd          *cmd;
>  };
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net=
/ethernet/yunsilicon/xsc/pci/main.c
> index 9b08580f5..42c5a1bae 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -29,6 +29,63 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
>         return err;
>  }
>
> +static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
> +                                struct xsc_caps *caps)
> +{
> +       struct xsc_cmd_query_hca_cap_mbox_out *out;
> +       struct xsc_cmd_query_hca_cap_mbox_in in;
> +       int err;
> +
> +       out =3D kzalloc_obj(*out, GFP_KERNEL);
> +       if (!out)
> +               return -ENOMEM;
> +
> +       memset(&in, 0, sizeof(in));
> +       in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
> +       in.cpu_num =3D cpu_to_be16(num_online_cpus());
> +
> +       err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
> +       if (err)
> +               goto err_free;
> +
> +       xdev->glb_func_id =3D be32_to_cpu(out->hca_cap.glb_func_id);
> +
> +       caps->max_cqes =3D 1 << out->hca_cap.log_max_cq_sz;
> +       caps->send_ds_num =3D out->hca_cap.send_seg_num;
> +       caps->recv_ds_num =3D out->hca_cap.recv_seg_num;
> +
> +       caps->nic_caps =3D (caps->nic_caps & ~XSC_CAP_MAC_PORT_MASK) |

xdev/caps is allocated via kzalloc, so caps is already zeroed.

> +                        FIELD_PREP(XSC_CAP_MAC_PORT_MASK,
> +                                   out->hca_cap.mac_port & 0xff);

mac_port is an u8 field. 0xff should be dead code here?

Then 'xdev->mac_port =3D out->hca_cap.mac_port;' is fine.

Thanks,
Jason
