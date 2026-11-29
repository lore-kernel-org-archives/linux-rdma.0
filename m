Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912587;
	b=J41meuB0YQIaTegzVkG9RbgCDP3mwmqQjf7SYIx0vKjKgRqaCs2YhlVfmQuyY96Oxrpw
	 4IdgZnloA7OHq81DgWELZGRrRL0kkCjHGPT5xB9chF/LPfI6R0vAPP09VpYmx3RftOLk7
	 3/0Te91Zw1gyh0miCsphv8j+1GHfrXmDu9txPMMk7gmK765+v2NCAQ6uwG/Diie+vX8pW
	 ls0ZYS4vbD5DEFEyD3AZ2eIA43xxDVqK8q99ukdBrkwvmUhFj4TPj8vsRgL0GxeD0x7KA
	 m+uYOjPP9qLcrOwqntwkLrd8kwo+WTMoFU3fRoBcxl2LdtoLJ2qzz0RmlyDWoEDkUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912587;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQJil8fexHSWVR8uca/jMpJ9f82+uAnW8vvjzZo7B0I=;
	b=f3TfXpnduTosurwBUmRae7E+JAjhn4++tg66W8zviEzqy4znpw98yMe81G9VGSbVkEi7
	 Q5ZLLVmZz7iKfpQ99Zovog0HLR2pD9LuEySlNZb3CMaQ4lYg/d+el0glKP6JpWZ0gsNKN
	 OC7MpbEFSbXA1TCDPv8Q4sFA6KEhx5hpcEH64NTYUAz0pj0bJEby/aRdpMdzNBQNjC2B3
	 ca2FF8T5aCqldiDRzJX//9t8AQaX8mx7Ej2J7/J7j8o5g5KH8a/8jVczwwWT9VEGNG020
	 9S+jqiG2n+i2kdEQxKG+1YfMcBSPMY8FWVcRVFGgKA0cST+WR0O6FmBHZw+cRjxgBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ACJrouNZ;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FC7606A321
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 00:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FC7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ACJrouNZ
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VVRAscIXrugAH0BGCeqTbQcdj0lV0klkm6NmMNV5Ylc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795912584; v=1; x=1796517384;
 b=ACJrouNZm6Gnqa1PSAPfiXiEaikMxR0p6+yRcZwQnxiZihdjr7bCA1LdJnRKs8PTzW1+2ul8
 4rzk8LHwkkqONBVgxvpBIq3LXRjjw5ehUbkVrcUHA3x3sr7PULOXMLZQGirIV/7KkpdlQMn6riN
 pFQDIGLqOPsE8CPECTmb1ZTA=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a92ac5320260c7ae;
	Sun, 29 Nov 2026 00:36:24 +0000
X-Mizu-Trace-ID: a92ac5320260c7ae
X-Migadu-Flow: FLOW_OUT
Message-ID: <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev>
Date: Sat, 28 Nov 2026 16:36:17 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR
 pages
To: Andrew Stellman <bugs@stellman-greene.com>,
 Zhu Yanjun <zyjzyj2000@gmail.com>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Li Zhijian <lizhijian@fujitsu.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261128140840.59003-1-bugs@stellman-greene.com>
 <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev>
 <20261129001904.79077-1-bugs@stellman-greene.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261129001904.79077-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/11/28 16:19, Andrew Stellman 写道:
> On Sat, Nov 28, 2026 at 09:21:58AM -0800, Zhu Yanjun wrote:
>> Please also modify rxe_mr_fill_pages_from_sgt() to account for
>> mr_page_size(mr) relative to PAGE_SIZE when populating MR page
>> entries and offsets, and remove the obsolete WARN_ON() check.
> Thanks for looking at this. As far as I can see, that case can't
> happen on current rdma for-rc and mainline. The only caller of
> rxe_mr_fill_pages_from_sgt() is rxe_mr_init_user(), which calls
> rxe_mr_init() first, and that sets mr->ibmr.page_size = PAGE_SIZE.
> Nothing changes it before the fill. The 4 KiB MR pages this patch is
> about come from fast registration, which goes through rxe_map_mr_sg()
> and rxe_set_page() instead.
>
> So I'd like to keep this patch to the copy and flush bound.

Do you make tests in your local host? Or just use AI to make static 
analysis?

Yanjun Zhu

-- 
Best Regards,
Yanjun.Zhu

