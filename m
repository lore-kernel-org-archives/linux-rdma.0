Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374407;
	b=EjCzGj+hxsbX5xINC3hMyt9j/Gu0N745BSFYqrZ81NVU6k7tDDL+B/cJrPkcGOnwJ9L9
	 d/OyRT2oc69wwicco3rsMMpRQxgWdY3Yr2kSk9WjLF3m2MO1zFxkEnZhYh6EF8VNOpHqn
	 SMQSTes5Gwxj92lyK3s536vHyYs7DlyEywEfq0zlWr8LSFhg44RwJCAzz4449Gv7BLnkw
	 jFn3Yh+8RZ0A8yy8GWw96rnj8qXGKPragjRxKXjPpA6OncXrB/E/ncNOnDzg7Xv7Khsb9
	 yMma/lKlwtXcg2HPu6dEMSuDQs9JAbpPAi1OPrPhpJ+C4vW2emGX+vR5mC8r4A2FbTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=st69OahZSj01pJPSq/gnJLbEicFAGos5obEyI0lTNZQ=;
	b=WF9lOcWBiYVNkj1JSNvPJnnlUiUCloi4BB9tCJsXBHrdJC4LedrHiCmIdH65aG9Ff2SK
	 K7qGIoNMc2tLEflzmNKfuX9HLdQ3ypWRE2kLm/E+iGDQ/hlgA1tBlG3LEFAewj1f5wA0p
	 Z9EkGdWYThZ0Sbvh1hnaw62M5TZ9+TfiVSwMktZfi0KuxWsRQ1aTNu0RguEkzRu8AHod4
	 jfjQDwKqYT+rlcfTYvHWyTRbKW+L270K7DTKLAyvLF92XLrfE4FhYYBkgbmnousd2kTJv
	 yixDM8MhtCzwwKjujJk9TeDIkYx3gIUIS+y3DCqZhGsTM5r/dYudJr4HgasRFElr3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=g+8Busai;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAC7606A322
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 08:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=g+8Busai
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4744455e9.0
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 00:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796374405; x=1796979205; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=st69OahZSj01pJPSq/gnJLbEicFAGos5obEyI0lTNZQ=;
        b=g+8Busai8Chh8nBAiyQfCPRm0i7ou1GCfUmd1ZaLnNr3R1kua6Uy2LGiZdQFFwjUgf
         3lJkzVWGJS1Wb49aAX6ZyJDQJThATRPUufud6XC31UySvv2eUZunRpS/VRG1YqY+STTS
         6eLS8ZcS6X5zDXztFj+EFCwaJJktpqcSO2fPUTCRQ1o3A3JfZqzcVZ3SPD4bW6/zn/zi
         zX/vlkTNmiqI/xyClKKHa4ayEMryqoIQJ0JD/mAVBZJ2U5B9z+DMvXoqDA4TzeP4XR7g
         EBwOkEjPZYMIbNnvD24OXB8JQUa8urzRQ+oBoDEjxAeG4efWfj3CWV+ZXmp7G+vvk8eg
         jgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374405; x=1796979205;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=st69OahZSj01pJPSq/gnJLbEicFAGos5obEyI0lTNZQ=;
        b=smM5E/zklNWmM9jESMlSFVFvTLkj6NbjOg3BjLRVuuCwAtjoKFIWLMhu2x1BAmAgN3
         VGc9kIYQ0DuzUkdjd/YX2ynb2nSYh0+5wNXC0PagmU9BBkBfHnyQh4+LT4v4ugWB3mwz
         azkeQbWtqGG1DKqm1J9hx2Fx8w7O4tnTqvkFc1T5YncuTaG7cSP78UsNNAtxaBKAQcL7
         IOzF8lD7aMuOdPQlNGf5xDSHF8+Gc902/1WqFsJqpBb13buitXyAmJ99JZDGLKyFM35m
         cL0HHfzEm8eO7E1d/yGOzpeOLoaeKPbV3FteKO0k2G/4UQW2yODP9g9VNCKt3+Itzow1
         w5Tg==
X-Forwarded-Encrypted: i=1; AL+hErFbRbcUAIN4oD/gKU2apCwz5BbdMUZMDk1F+weAfDpA/lOvsptjD2YFFcvoEdyBqaHCXRyyawUWeKBE@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lej/YhSeeXNOOmQWcmXHCz2Ztwh0OaAL91gxsHbU8kWNm+OD8
	ovs6jvjvO+CQpyKuDys3TtxOsdnoy6q207JcdXJYdhr+a7CuV0HDjfMIX860/IRudo0=
X-Gm-Gg: AZFdTZewZmv6hx+Qrwu7q5t87cLwRmjyerkrOiaxPBN1pmEE4G9tdNm8TRAGxuijWmM
	7VKFCD79oh+lp/LDsLKj2LtJeaHmiFFekNWxYuTDd+hvZ74s58R3AhH2jpsRdI0xTw89mOtcpad
	uPGtxmGQJncY1O82iQN9medn2X2+5qpgwU1zwB4Qn7uBvtAUvZTCbWLAyC8d/NCYv6JWmxsUcJb
	IIWZT3atJYm1bg3BUXqdRf9rcj5izlqLRwmJZNPLuK6dCF5JfD+KdYNuObag1l+bHxHVNGYiLLt
	FODogm7kebzTCwi22qnV8xa+4Q1D2KJL/47t+6dz+ijQcP8a7/ru8DKypa2EleYX6w55U1ehewb
	f16b06/aYYJW36CsDuwvzTSORGKd/kvSXrhl2C0L1YhT6wYLPDmMdTgi+tH/7JCv0IiOsFxivKl
	Brtj6cfU6qi04hepTSPuepFUq2dphYvaxQ1sfxvAElI3gaaIiSj+AXvUEVSsrHKyg4pe3IXPagz
	bsOk18wSVvvj0J46eW0mjYrg5XNFgyKf0Zyzhfs7Kp50I4PcbIGe6Wbmgavxd5PRP0dGlTpHeMt
	vKsmrHPPQceMFx7bAuxmkXjJI02t25JFv9nlu20=
X-Received: by 2002:a05:600c:4fd3:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbeb8bd6ddmr22867595e9.21.1796374404478;
        Fri, 04 Dec 2026 00:53:24 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea297f3fsm35554835e9.1.2026.12.04.00.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:53:23 -0800 (PST)
Date: Fri, 4 Dec 2026 09:53:19 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: jgg@ziepe.ca, leon@kernel.org, allen.hubbe@amd.com, 
	nikhil.agarwal@amd.com, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [for-next v4 0/4] RDMA/ionic: Accept CQ, SQ, and RQ rings as
 umem attributes
Message-ID: <axJ_YyrZxXJlSrXt@FV6GYCPJ69>
References: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203110805.2577721-1-abhijit.gangurde@amd.com>

Thu, Dec 03, 2026 at 12:08:01PM +0100, abhijit.gangurde@amd.com wrote:
>Let userspace hand ionic queue rings to create_cq and create_qp as
>struct ib_uverbs_buffer_desc, instead of only as a raw address in the
>driver request. A ring may be a virtual address or a page-aligned
>slice of a dma-buf, so several rings can share one dma-buf.
>
>The get_context bit IONIC_CTX_CMASK_CQ_QP_BUF_UMEM tells userspace it
>may send the descriptors. ionic_cq_req and ionic_qp_req are unchanged,
>so a provider that does not send them still uses the existing write
>path and ib_umem_get_va.
>
>Userspace: https://github.com/linux-rdma/rdma-core/pull/1862
>
>v4:
>  - New patch 2 moves the alignment check for all user rings
>  - Discarded lookup inside the buffer descriptor
>v3:
>  - Move IONIC_CTX_CMASK_CQ_QP_BUF_UMEM from bit 1 to bit 3.
>  - Rebased on for-next.
>  - https://lore.kernel.org/linux-rdma/20261127040832.16908-1-abhijit.gangurde@amd.com/
>v2:
>  - Fix sashiko reported comments
>    - New patch 1: bound depth/stride shift counts
>    - Reject non-zero qdesc addr for dma-buf
>    - QP: pin validated descriptor copy
>  - https://lore.kernel.org/linux-rdma/20261126044811.3458258-1-abhijit.gangurde@amd.com/
>v1:
>  - https://lore.kernel.org/linux-rdma/20261118152313.113714-1-abhijit.gangurde@amd.com/
>
>Abhijit Gangurde (4):
>  RDMA/ionic: Bound user queue depth and stride before shifting
>  RDMA/ionic: Check user ring alignment on the pinned umem
>  RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
>  RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes
>
> MAINTAINERS                                   |   1 +
> drivers/infiniband/hw/ionic/ionic_admin.c     |   2 +-
> .../infiniband/hw/ionic/ionic_controlpath.c   | 148 ++++++++++++++----
> drivers/infiniband/hw/ionic/ionic_ibdev.c     |  17 ++
> drivers/infiniband/hw/ionic/ionic_ibdev.h     |   2 +
> include/uapi/rdma/ionic-abi.h                 |   3 +
> include/uapi/rdma/ionic_user_ioctl_cmds.h     |  15 ++
> 7 files changed, 153 insertions(+), 35 deletions(-)
> create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

Looks fine to me.
set-
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
