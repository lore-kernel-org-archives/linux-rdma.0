Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576901;
	b=tZJvHu7lO/f9XspoXCz4ci6853HGHw3tQEk/AQhASFy5LAyXioHyZo9Mfo6DhTgEtCeK
	 NFNKZfBjCDDOs2R2vzck9hmHW5DhSyh9Cc/mzxRRfRXC2deK++9fKjfR31HqzRLmoHLWj
	 l2kk7aiFba5sOPBexPD8oSrop5SSeMrjc0CNtvLC7Ft38go8eisbdBq34J4MBjEAmGDEy
	 E4jo+Kgph3v40WZi2UcUQbHznSrMsp33VY/z6RT0DDfsp4m5MgbtxRRvh7F63kI/U9EIU
	 j3b0c7Xx0PWGaYeRw4a8zoNoNdjdLbb7M+P0cuDJ+6WqUUcmn5GLndDssz42RVDufpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576901;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=HjD69rWdrOs9r312huMOGzanBuOaOoaKX1yR5/bqtHQ+gCb2utADrpGiut+YPlUtX3Y0
	 7qe2aNqUHEA9HT/+P0Nz5fmTp3cMfy2QktKTH2ARSoiye3DQ0WhefqxpbuvXdK4wdu6ZD
	 2zIec0Y3mMop6qMLKzQplKe+7lSUXgUilxsDjEiKWF0tuXKK3MVQyZ72PouyrBPoRoGhE
	 fI4Y2t0nh/Gy2CR1Q7v/Augl9o9p1OwWN2tuf+8A2nUEhhqwLQR565C/rQMjDGsNswKCL
	 NwUbEBfbBqJhaOt1GJBzWqlMjktl8dStFVLn6/DiJ410QiZ8HxqtekZv1WAEkb7a0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78965606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 17:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78965606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f022572c85so1199769e0c.1
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 09:08:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576900; x=1797181700;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=nTxKiTie5cQ5me2+WqytTSU5UbYN+rOtDIV4r6QHGx3WoTWPd6mtNhy1KPzT9Zjgcz
         HcF1ij42YMjQ5ix4Xb/xDj1+tabLpOcNVfvwbaSrwyBkPxnWSA3CW0BxttCzQOCpF3QQ
         86BdZSINf3h29+wGlSwNz/5SftVeMS2KSlOf+bfcM4AU50dGtGPdLkE4LV1asU9DdEbu
         qq1RVmvXHfW+lVJAcvi/4uAaQAe51VP9KCTXI2DMNB0WtVcTL/lzy78+TNJG94esmRoA
         hDl0tllulgcCiI4P/lWhr9Ub8v+aDiehNfMHW7MoDFhQqATAIOaUXV5TfZTXNKoLJbVT
         qeBw==
X-Forwarded-Encrypted: i=1; AL+hErHq07F8XJhF690xsT3yxcYGUz0vy9QCPqfN4pLclp2wjuPk6bkuJxad3Em4+iLJQN2bxMspLj4I2uRM@vger.kernel.org
X-Gm-Message-State: AB4q+uHPyOZLeTLnyEy5ubP72aNLdhQo7m1chGEcxztBUSGuh75q0UeE
	tNo7NNSUetbwERv8MD8Hm2pDf2zmElB1LqLg90/BMZ0Unatw0DF7bpwVAj+vooKy
X-Gm-Gg: AZFdTZcSmlWAX2UxnEw/LyDpYSXz0YYMyigHFCzUR8Qxs5EQCX4ka6URjKHf4gs0JaJ
	zca6Fssip8spcUtpu1078RiVzPuIsoJ4QYmGanHu+vZxYTpPz8BHqJaJfG8QuHZCahPzZZMlk6u
	CkqB/r8tsj01p+NfCBDN5hnGQT+GsWD15nblfi/LrhXm7zCSGYRb0O1v4R0iCkkHWkxn1GTjBrD
	wTr96TuFGasHCT5ncaXboMPEQyexgpB1elMtn4j6f4aA8x/VIF1q7NmOEkQVohnpQDhAyn/3Y9G
	ylA0viD70cKbSw6yhrNR+wiMwmbqQxnjCXmVS8hTPP+9+Q3dLeZFnH0uaChS3pRf6WS0FNBRn+6
	yfKxgy8oDoXQahTL9/FGE1LwucDEzY3dPWjkTYvOWo7O2VIr7XJugmMnx00L54RqVZMGJZtJeaP
	5ora2rtOOGZfn4ylFw23rbRDrYcxNOEs2l0JxpanfOFZ3SjVPUmu1Xdp+6VZ5rUj1tqF8r+iyBH
	qr57SWn1vnAxiWMUQl3nTqa3QcnEJWUEqAFtNLTHTnyUBQDkqMzrgX0GSWoVEjaGbcjkhvurwaD
	sVeMkMZG5Hx7VyyVPsqukIVe7+NEQYDiZCOcG9CScw+TRHzjuoqzrqVfTqYW6G7gAw==
X-Received: by 2002:a05:6122:62a3:b0:5ec:5f1b:f725 with SMTP id 71dfb90a1353d-5f01d113ef9mr7123758e0c.23.1796576900356;
        Sun, 06 Dec 2026 09:08:20 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db9134sm3889325241.7.2026.12.06.09.08.20
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:08:20 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so1340021241.2
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 09:08:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdpf5KmAv+OWkemWbwXz1FsHK2SRoZQtq9iWx7j2E0Kp4HUbTpiFgQbwmLkZXZFCWhEIq4s8W97qaf@vger.kernel.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
	Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
