Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917458;
	b=Tms6lWHbMlUpR1+458guPl1DMvgJ99A6PBrDz9iBenUNTIChMmT2DP29jWf1DOo9Rrl8
	 MsjKjSYkSa06RTP+F3X8BjumVvkjSQCSUX8KrF9xJRJPC0UKgVLDGdQPE3/NvIH2KGDZQ
	 yez/KKNn5eQkDTDQD73lAYUs7uLNkonPQvaan7qlXvN0PCgl968fuFV1+yllZXfncCqeL
	 /eGxOjDBpeEfnTY98mZVALi6ObpLDHNe+P+4knk/0vSCForlsDiEO48+WKVPdFMLflnqC
	 XfmBRllA+Hkh4vdQ4SDZv8m/zVmMnw386El2vKSH/glHEps3PC7f3GrmVaZdAy6qBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
	b=Ckmq9N7gLkqm1+S44XZP/sETn1MQe7dqQgQf2tzMTuNb7Mf2yMGxygcca2kqETZsFuj3
	 sL9+Lr1fGfRDWKbTNeGzK1Lm3GfHn6LCHeWNKpDEZvN9va8MG4UVIkxBYZpB/ox/lP3V5
	 nIuTxgfT/8NL2G6zYAQrpJIolRD7OAATvz6Skvdl8lEk1fN1EjB8HNck5efitW5W6k3qj
	 4LS1a5M3lj6QlYZK2lcjCzEU4N5HI0xHFr5Iy+w9qrJ+AcPNUg+zu9H4Bjpc2ohimKUQv
	 MEi+Mvcn4mxxssFEy29KFKoKinMyHmdSgHI76Rd0A/JevnXDU/Ed+dj4xYKlQsf4mVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O24EQcMs;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E058A606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 15:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E058A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O24EQcMs
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9497a167a6aso122424885a.1
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796917457; x=1797522257; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
        b=O24EQcMs9PZlY77kyFJa0ejtJibTdW0gIYII9ewiHEy5ZX1omjn73ZheNSrcq4x3Zl
         khTzzbWJOOLeMN4M/JapLILWjLJCrVLuRouJZ83oEOuWHfh25jx1WyL8fKr4Ef6et+RZ
         L8Tk4KV6e2cSxfKXemg5wZtFAH1cVWm/a0UTLUOYGPbCJqiZEuX9NUSWKB+GvqO2oR/l
         LHkJrEA6wR7uFQiluhF/4iPSxusqvpEbqmV6a9Y84cDK+RletWYFcgApHcc3FS8HJqrb
         Y1N4dYxfsfRgaA6P85bd1lXLLsny+oOHBNqbhAWPNPUoBhrXUqM5Y693HR0AhLuRHxNS
         3k+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917457; x=1797522257;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fs8EY3+yLEY6gGzEpd4xpgxKlgcfYSkffWBZmccRW8M=;
        b=QvVXo1E8DMjlC+zVJuHAfTIwg+4OMneQqVxY1t9f+w+eCtSxRsqyPxoXAIxvXdfZ82
         7pm7Nd04Cg16sr6AKra10Zeuf6QxuDhY6Y2Hi9LED/nZDxLAO0DjVJ3GA+kJ5ZdGQhlw
         Ye/EidEq5dfxmRax1ucGbTlf1N1t+NSzY1oiWEfcmGl7+q6p8KoGmKnC2X2t+vDuS86d
         qjDM6WIp5juO6MvDyRgjaLM2DKmPRC66WI+rjrh1RbnJSIXeS9dnaeAx79zqxxhJoc3L
         mzFiER5/tIWt2L6WOJZsGOhgTXza7VLUiJAcdimKAeeU5VQyW1BO3abHAqylwhs5pn20
         q0Gw==
X-Forwarded-Encrypted: i=1; AL+hErHFIUtRwB752tJCCskJ8e13b+LODODSXgna4atxHsrtXSWZbVD4vgcH5vvo36CB/CdnGUSW0g5FL64H@vger.kernel.org
X-Gm-Message-State: APuU4Z9HnfANTfxI9YdVgPQriwfejJS8Uobfyo3Quu0dudKgtjmJqjg/
	cylWAhFCX7+ENdkaXp0oq58mQmSaZDPm82c9Fg76QPqVNX9RzEsIlIMeXZDkhv6ZFtw=
X-Gm-Gg: AZFdTZcqKd2FFNEXbJaPfzvoB1m4dwHs2Z9onPHvPo9wMphLIAko6KoNmKVzWmwZ1ge
	/CJgQV0hV3pqmgDNxTV4EtAWBH4ixNi4M5lR3YIEaKBi2vHTROtwvryyshvadolf9XZtRBgQ3eq
	JaumN32Oo1UfUePwMxCNlFk9+imaDw0mGXyPkw352UCI2oDXyPwf1H9t67tq2mAw5cTKWB8rwk0
	eCUoPt3pQwpiarVvcgGKC4Xy5wlT9XcNIGSsrlP9HckjAIv+9EZubNGgXns7TGpFiVcZ5Wepike
	4V+PF+w1uPiWjgCZjko62f5wn7elRSODoNRLdVInXwYHNJsqF0cOZJJdCXEKwGskWiEbo4nehLY
	MYE1SnRzqXVAOJgn8rlLB+X3GQCMxaXucTpGuoiqdfqz1Yta7E2wIMtF1l6BbrhzR7aPcXhiVA5
	A57G4DHqoRNJKrQWOC8Or+LbF7kdKLRlaNolb8atZoia+s5W2mQ1Y+Loq2GqsD0CLeUdYV+MvXq
	94Mwvirxescd1yNpjpYAIsl5imNwBMLkHmoQ+SlXxQ0Fv3OmhT2958C06M2mvnEDlpaX7mUoP1a
	Gos2vcO5K+CLxgb29bYruyAYGQp1a5G5g+U0ryFULeYASGON0j50zp3ag+onFbNAusRiSwfc4+C
	S4ViK+V+KXw==
X-Received: by 2002:a05:620a:1b9b:b0:949:70c5:c0ce with SMTP id af79cd13be357-94ad2dfe83emr500251085a.19.1796917456830;
        Thu, 10 Dec 2026 07:44:16 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fb515sm463667485a.14.2026.12.10.07.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:44:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgJb-0000000AF5A-2GVK;
	Thu, 10 Dec 2026 11:44:15 -0400
Date: Thu, 10 Dec 2026 11:44:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mkalderon@marvell.com, leon@kernel.org, ariel.elior@marvell.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	ram.amrani@cavium.com, rajesh.borundia@cavium.com,
	dledford@redhat.com
Subject: Re: [PATCH] RDMA/qedr: Fix potential double free during PBL
 allocation
Message-ID: <20261210154415.GC1855835@ziepe.ca>
References: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 10, 2026 at 11:17:28PM +0800, Guangshuo Li wrote:
> A failed PBL page allocation frees earlier pages explicitly and then
> calls qedr_free_pbl(), which frees those same non-NULL entries again.
> 
> Use only the common cleanup, which already skips unallocated entries.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a7efd7773e31 ("qedr: Add support for PD,PKEY and CQ verbs")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/infiniband/hw/qedr/verbs.c | 4 ----
>  1 file changed, 4 deletions(-)

Lee beat you too it:

commit 4b3d0b1d36e7a56e6fe2275b3f282e9462cad0d2
Author: Lee Jones <lee@kernel.org>
Date:   Mon Dec 7 11:51:05 2026 +0000

    RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
    
    On DMA allocation failure in qedr_alloc_pbl_tbl(), the error path frees
    each already-allocated PBL page without clearing pbl_table[i].va and
    then calls qedr_free_pbl(), which frees every non-NULL pbl_table[i].va
    entry a second time.


Jason
