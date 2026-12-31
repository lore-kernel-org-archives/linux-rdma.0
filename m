Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753630;
	b=uVXYnrev6hJFsmB2riXXu9fosolBUeT1dHKA6EvMLSmvAZ+qLmze3J+NnWADbfeD6oGN
	 2/W5Rz5GNJzNUw29vn//gy7dtZyMH+buUg07raw10S9zfoWFzj+R5p8IPtOmrU3RocZ6L
	 oFQfXls6Vauq8p7cdzNdcZLMUsj6nPtndpyQ55qqwHs+vWZYww1eUVeiSj590q2hFnio/
	 1sNJMqXtyZcO+T5eL4m6wJnrWBW0+w5tUj4IAGzarSqBfojnXCM4pHhn3/BjK9CSgW0h4
	 27hGSEHT5jqQHmgZYAxHhcoMZ6brj+hMhALnHuzRVgKo2zMvOc04hrHeZX90Yq9C3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eMIcJMQKsjteW5FTINjrsokuGzGqrLksYj6rLNRS7CM=;
	b=VPx976UIru5ggqiZbX+tamg0v9cpjwPz2np9JfiT0QkI9j12NEjzwO24ty1fWc+MLnpD
	 DPD4EzQ67Q4zQYtD3bQyIBTJ9/NNKv/E5ftekt2jXnwjIu3I9zRNx6n9i+xfeWNCy3wdh
	 NByDWMsYmjC+GBHC7bRFsELUtjrfVH0HyYHuMys7guMglRBZBB/4S/+Akb+J83s+ktblm
	 AKUmDmvLGjXwinZAJBx1Obnbi+2ws+lfIF+ec+mXZzMOGTKiaXK1WDncvPE/fY+6LJoZn
	 AW5gssmEa84hyWfTlVZvsMceKCTFAVKwAIEZv4ROOaTISl0MyJ+pRoRadVtde3Bn5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiGvQsFB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F423606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 21:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F423606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiGvQsFB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso60010445e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 13:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753628; x=1799358428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMIcJMQKsjteW5FTINjrsokuGzGqrLksYj6rLNRS7CM=;
        b=KiGvQsFBx5R5OwbMIOYlS6esLNs0BTdu38dfQXm4byaL+eMsT71PSPbHw3Jggm0UbT
         JpqJ6f4hzQBHL4qCPA679hZRiNXd9AZBTFOOfJ8581wj2jv65X34N6c7zxbyPH786YW5
         4kps10YMDoqherMKnETei+7qVHjUkTDyb//gzMLDPO7rRguNgaSREzvFvTU8I0oGiIhy
         9NMiUFjRr272CNEL8KS3Eb/76plnJkIRPtB2lUi+eG9P1Ju+PK9CWHqPB3Y/U5Oq9/J4
         WH14HCIa41Jlz8RaHNXgWYtVX0cU9R/+4WI3oB51hCBqckLB27KM+gZfVv2R0bu/9U/f
         PZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753628; x=1799358428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMIcJMQKsjteW5FTINjrsokuGzGqrLksYj6rLNRS7CM=;
        b=tOoXp7eG6cb3sStQ6+7SgbXYTP52XxZgZyQd/KWfyyGagRXzcEShi6k/FNrBYsx/2o
         60djqIRgrA9qw2F2j4ww9VfkpjM123FfdH38ON3QuvRVPomEnNSRg8UXD7qls4LnD5vz
         LF7/VX2ClIaqYKve07jBcxHtNBlz/EsPcBS44TgR4L7kDK/nqOcqSO6KrEGkIcvLivA1
         ydvXwl0G52S6ZoU/tmq6M1XMSO//Mhf8RLRBfFQi6M4Sf6feeNPePKNbLlJaHyKm+Yan
         sSe3z51MBupk2/ZTcFpVUNn4tU+UocZcjgMAscyI4qfbFLGrrMsvujJ3wEkK2VruYlTt
         mI1Q==
X-Forwarded-Encrypted: i=1; AL+hErHlIPv8t7PEWpU4MVn2G/8EHWstEhiNW6xROMRmi+/evOFX0Cov36ggksocnJ993hsVCy0g+shF6WSz@vger.kernel.org
X-Gm-Message-State: AB4q+uFJtQHwHoCTo2q/s/McYF1DglPPIxL8g26vYg7Oz+R5poOa8s76
	0hE+5pKRdA6vceJCuSHJlNbl6nVPvzSzXKgxqku0ANAhjraAW+Logyy8
X-Gm-Gg: AZFdTZfV0c/kGyvzFEpmLs+oNuAdMa0emwVc1zZDw70BmkRU/q30T1emMiLI6r9fWdu
	PWAg9fjpklphKWvjBGIenovTqKt8a9UTyMlaol9cdnm/Nj3MGKr683hPsqq2eWzJnJxkcaWBeP+
	HTwsH8id+vOsrLeh2fR4O0LtzZFL1MLd9XaW5gdM8c8zxIGu3iyBmXIjwkXdR+l+VtVe+Pd1GoZ
	0urVQFxgOCY+LBgdM7iEDQUbBWOpPmTs9WOm0OK//0lAmbP9evYmbtMRBMTY3yMAqxFfuD28506
	ivXMgq3+oRV96l84t5KFSqlUs43c4ArJV5dXpiqDrZtJc+zV8lbEMLPPF1TFnssuaUseCb2oOoi
	fvAUw8R2TfhF6KEwtPJgfYFKESC6OztymHtp5Lz9bA4L+W8msfnw/4QaWrY6kcme38ba+dJ0xel
	mWWblpwaMA0ia0RWs3ay1+hNpWiqnsosHFDJPw+WONQ0CCQsz9pRQsM22ZVmH9/yIbdgpQDYdTq
	ZTIwBN5jozQglzE1pflouWgd5e+2QKZNTfYTl7Dm2e6h9I3ObZFQ6NGYLgHg0BQCoez3+hQZhaq
	H3BUzNXRuZkew1DzD3VWHhMi0dx0GUbegnIp8HffQ8zCPSL9beZxHv/pYz+EpCw96c9KgtWgUE4
	=
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr390832275e9.4.1798753628339;
        Thu, 31 Dec 2026 13:47:08 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1143784795e9.3.2026.12.31.13.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:47:08 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Potnuri Bharat Teja <bharat@chelsio.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: RDMA/cxgb4: queue memory can be mapped after the QP/CQ/SRQ is destroyed
Date: Fri,  1 Jan 2027 00:47:04 +0300
Message-ID: <20261231214706.2660641-1-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

While reviewing the cxgb4 mmap path I think userspace can map queue
memory after the owning object has been destroyed and the memory freed.
I have no Chelsio hardware, so this is from reading the code only.

c4iw_create_qp(), c4iw_create_srq() and c4iw_create_cq() add
c4iw_mm_entry records (vaddr, dma_addr, len) for the queue memory to
ucontext->mmaps (qp.c:2284-2331, qp.c:2787, cq.c:1131 on current
mainline). Entries are only removed by c4iw_mmap() itself (the only
caller of remove_mmap()) or freed in c4iw_dealloc_ucontext(). The
destroy paths free the memory with dma_free_coherent() (destroy_qp(),
destroy_cq(), free_srq_queue()) but leave the entries in place.

1. Create a CQ, don't mmap it, destroy it, then mmap() the key from the
   create response: c4iw_mmap() finds the stale entry and calls
   dma_mmap_coherent() on the freed vaddr/dma_addr. With dma-direct that
   maps pages that are back in the page allocator, read/write (the
   NON_CONTIG case has no VM_WRITE restriction).
2. mmap() the queue and destroy the object without munmap(): with
   dma-direct the VMA keeps mapping the freed pages, since nothing zaps
   it on destroy.

The doorbell (BAR2) keys stay mappable after the qid is reused as well.

Removing the keys on destroy would cover (1) but not (2). I think the
proper fix is to move cxgb4 to rdma_user_mmap_entry and free the queue
memory from the mmap_free callback, so I'm reporting this rather than
sending a partial patch.

ocrdma looks similar: ocrdma_mmap() uses remap_pfn_range() on the queue
memory, and destroy frees it with dma_free_coherent() without zapping
existing mappings. In addition the key is added as virt_to_phys(va) but
deleted with the DMA address, so with an IOMMU the entry is never
removed.

Assisted-by: Claude:claude-opus-5-5

Thanks,
Orkun Emin Sarı
