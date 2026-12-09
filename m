Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842659;
	b=yGR4bIXsT+ZV2p9Mmj55Rj/59H5j3PIn9fEkXhSoU/A1ubEqSeHpsFwpbQm72Yca+A0d
	 CCWFUj1pDbyD5ZamvFs7OxUuLCzhJdmjnHtfdFp+ySMxPWNb5zHsjiUth+wOI2UCX7EQv
	 SwJ1OhK6G8M3aZ6SuBNb+OIwrT930kxOZGZt0Kr7JnYntDR8JTv9XEErii0PNsf+npBkO
	 MtIxqedqSMAvGIZS3UXCIvC4KajJYIW3DlPcr/7Y9lHQKjvs6YvTJRmKRzK9MBC/ZgrXU
	 bjb4fY/bmymQX+0INnDnDuyjkjoE+IVNvFkqjdCxIVmH3rtJEgAS5tinFY5b0Q81Qwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
	b=c/pQSlSnTxSkXz4uD6BpXzAp3zpuH4kiGRYdgTXhlZi4zaPYeh5M5v4Q2uZhXAN9Xde8
	 82l2zSP6YfHyxIWQq90pi1rtDKDphKtCC28V8CkIANNxpSQzCqVVOeJhV2w+TnrN7/orD
	 MSXRxUU3MMAG6T5PSTso8VwvAs3/GS/zoteLKNAcLsiN7xWBXfD90RTJd1GQy75X/Aqw8
	 B/hgj8fSH2GY8YQ04ZXNlpl5ANXjIWC02fHfez0vnXjXXdHvdsuI7nuPd7dke0fycseyo
	 JrzGYPL6biFlFZwlinzdczFpWRIyvvPBVboksqSN4IxVjjZLVpz4fpcdiTKvJdZwghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Mi73Zv6r;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ABE606A336
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 18:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ABE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Mi73Zv6r
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949657a20d7so102847785a.1
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 10:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796842653; x=1797447453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
        b=Mi73Zv6r6xVpGEgiOn0gpx4lmgx8mPE6RzSjAf8US5TAwlrGCvbPZD6xnVnYFc5fxx
         q+/aVSfROpG+LmpYmF8V8FIAlkNf59xjUswPn6aqqS1PzKcVekQbfT/jhWiQwn/6b5gm
         amAcbAOy3xiUW8yvyxRFERwK0fYLwFzObTcyM5dfmBiNX9LOyBfLhIiZw6/nkADscDaM
         DRFg1R6acJXiN3POm3lR6rVPsDU87JvIwVc1espSPX1eUZOyH5kD27a5Z3jDwbySEc38
         DFraljPlZIBjC/A6upTXhibKXpnbrt7kX3JFcLCeZNwwNqB3G2f+4RhPc40AUsBuE3F5
         cV/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842653; x=1797447453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhJ1w+G+N6B+39tZx4YwcOzxmkyxAncKKS2dv475aLU=;
        b=j16dTb2ZIsjf1YKmjrJ0uMebea5GHNDLgf/aIDJxHTN+j5my26wRE8pAK93fe/ueo0
         EiFdIdlPkZINYQ461GV70fQlfZdcjtSwXWzEiEk7Tq9oj/g9WQvsjAYDnXy+IyFJXc6b
         A2tpkOdY2Vw1II8o+bfsPdQGhIT0eNPCMIFL+REJLEVmYh19baLoR71Y9CA8CVsL6jPL
         oa2yg+YQu/3ys/gwF3rHRQMWtMpMHJpH6ffsL/yFdfzrITovX5WGHpnDsyj7FuuFlz77
         SS9PmYm/lPRniC1efDBVBrre8Q/Nwo9YjUEFY4TTbfq1Ma7LSp6puP+rJd8cVoacWTo2
         Cwuw==
X-Forwarded-Encrypted: i=1; AL+hErHEzuHbQHG0IPHZaxfremcrYNNy+FSdZeIpHSoFtwl+Dq0+EAlLsyjLxDX8KL30H1rKPI4EhGoN8sP+@vger.kernel.org
X-Gm-Message-State: AB4q+uFi4757RXk8qqUIQMTNDuQNdP0PzvLsCx2hnYHXRWAQaWLtKfcc
	s92VXIbBJ12djezQo5dN+ZirA638vWT8NHP89Dj+R5qST2XQAxYfbZ2UQvZDxYE1cJw=
X-Gm-Gg: AZFdTZeMu0/vl+WJl7zM7zwWaKBKq/wsa3eNyfGKkBSy04hkNh0+yh/LNAMYLvZuHog
	8CiEfyikcwWg/FslYkTIWRr/mPqAEQNCxiE/wUMusFk87MY9fv1SwqPaqjePQFNpYqrvVTupfZK
	NRYHrVg6DBJkhj+yC1ODREeuA/mhIjexrHfkuLLmB/s2TtEErk2bT5i06MqkA8LyZkx+XDf2zgI
	vpzKZGJR7aEvOhs3/ysdaITq7pfvzXU+ThG6GwfAyLVSLXA0HV1Uz0FWxuIITT4QG6CA7q6Ng1a
	q2Y1iO9SO3iHhKSp3hr1fmU7WnOkt4wlQAVEIHKikYCEFAHF3qj+NRGtckaGhl+qo7ekeeXD+vs
	VhZZeal0N30yolY1l27wFXFti2IHQHeBMOzcltYVeLtlWtb16xOya8qiXHQYDtj/vByyCnkO4e0
	r/TeizHV5TMEj8EI1d93ePEbHefy4CVoC2vQqTf54wEsq0pV2eXFzuqRqpjNrakRvqylNH6ZqNk
	1gIgoq0TSE3SkwkJACe5xs+2ZszyZlOsAmSefdyoylTolmlykuLsOTGajhWy+2mRPlikGTS/zOr
	FUEt6GriNkKwPs/c90jZqQJfgoiEhGDwmh1evQPt/esX0GuomcHeZd2qF9ZH5ZcZ1g6PJy0M9y2
	8W0AOPQwE
X-Received: by 2002:a05:622a:3c6:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e7da0ccc8mr56787171cf.19.1796842652919;
        Wed, 09 Dec 2026 10:57:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c46d438sm27978651cf.19.2026.12.09.10.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:57:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbMr5-00000007p5m-3Hmd;
	Wed, 09 Dec 2026 14:57:31 -0400
Date: Wed, 9 Dec 2026 14:57:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: leon@kernel.org, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jiri Pirko <jiri@nvidia.com>
Subject: Re: [for-next v5 2/4] RDMA/ionic: Check user ring alignment on the
 pinned umem
Message-ID: <20261209185731.GA1855835@ziepe.ca>
References: <20261204114943.3530599-1-abhijit.gangurde@amd.com>
 <20261204114943.3530599-3-abhijit.gangurde@amd.com>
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
In-Reply-To: <20261204114943.3530599-3-abhijit.gangurde@amd.com>

On Fri, Dec 04, 2026 at 05:19:41PM +0530, Abhijit Gangurde wrote:

> +static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
> +				  const struct ionic_qdesc *req_cq)
> +{
> +	struct ib_umem *umem;
> +	int rc;
> +
> +	rc = ionic_validate_qdesc(req_cq);
> +	if (rc)
> +		return rc;
> +
> +	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
> +					req_cq->size, IB_ACCESS_LOCAL_WRITE);
> +	if (IS_ERR(umem))
> +		return PTR_ERR(umem);
> +
> +	/* The ring is given to the device as whole pages */
> +	if (ib_umem_offset(umem)) {
> +		ib_umem_release(umem);
> +		return -EINVAL;
> +	}

This doesn't seem quite right, a check like this should be expressed
by calling
  static inline unsigned long ib_umem_find_best_pgoff(struct ib_umem *umem,
						    unsigned long pgsz_bitmap,
						    u64 pgoff_bitmask)

And describe the appropriate HW restriction directly.

You have to call a find best function at some point anyhow to get the
page list, just call the right one.

The only two driver places left calling ib_umem_offset() are probably
wrong, don't add more.

Fixing this should probably be its own patch and then just drop the
offset calls from here. The rest looked OK to me.

Jason
