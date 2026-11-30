Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014673;
	b=TaqdLYBA42yzVlAjkgjSiPB36vjPK+5QDsyUdm8Pk/5XEV0vjtFHZxHgPZXLY8b5y+jP
	 Y59sA3+s3tdsi1i7gHcOdrL96zvN+mEEXfJOW//xUhds50FelkbVcXN6THXZGh5PDrcQf
	 QXnW6+TuDBDaL9lYpQOx6KmXlyRLXb7aYkewInI1QETsmLlioi498qU9Y/lP8xn93OSDv
	 qqVZzIrqHC6c+xDcq7gB/eQh248DzmBmAN6zyW+TVNeLmzWfuFafk77VxGgxcZ0qZKIko
	 OeFovGRw3PC53zJ4wvsVOKB108bGG42+ZnOJDN8hReCTkRLpHhmm4DTtrIdl11SPnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014673;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WSBK5V6j9623ofPoVkZYBNKFl7tOOp1bheCsQRQkhRQ=;
	b=edCLFUrrGOObpZB6l+29IlSxSwU/bJdH8WiJQwp1jNg1dktoanha0EnxNnUIUJDc/iTQ
	 Ajmmc9dCjF1vJXdkqB/fRG0PC39Y8OfV7ol3Qnp+YIQJ+4Y7g9OvyiJFoCFDbDuS9Kha3
	 yKvZjwiGnexCKvkEE0vK4MNxo6GYkQjYbhQsf8RGud9+VaY/PsG9nA8OXiW69xs2T9EQ1
	 pPLDV6exYfCJ+PdN99aHCF2CehD4ei6spiXMN41IW7kFPlKIVbfQBlKdWScEAwo8mckRr
	 rI3Ct+z8fGU7PZ7k78QvANiv4OTfEdSyA4XiFCTg1g24g340yXMPlvOXY+5JcqL4axA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kcg48fw5;
	arc=none smtp.remote-ip=91.218.175.159
Received: from mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C398606A325
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 04:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C398606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kcg48fw5
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ai5ju2bU7TBGfBmVesCn4XNd32w1GaXW0arT2zu47yk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796014670; v=1; x=1796619470;
 b=kcg48fw5+88tbn44euucaegT/fkzuH2irJL59t/+nQTpt7+gpnWpVimDU+jv0AvIuHi0u2Mr
 /FXJQX7Ki0DAARL1Z0Mbi7GDO81sxAppSO4eBytwCNeHCCIrERoYvxHY9IU/r6Cr9n1Usz43SXw
 saTSWQH3RbBZhf58cMBJOCKk=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 71783d9b24d91a7d;
	Mon, 30 Nov 2026 04:57:50 +0000
X-Mizu-Trace-ID: 71783d9b24d91a7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <920a6176-c633-4e10-97aa-cde8103e94b5@linux.dev>
Date: Sun, 29 Nov 2026 20:57:43 -0800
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
 <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev>
 <20261129135306.80838-1-bugs@stellman-greene.com>
 <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev>
 <20261130041003.16909-1-bugs@stellman-greene.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261130041003.16909-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/11/29 20:10, Andrew Stellman 写道:
> On Sun, Nov 29, 2026 at 11:16:37AM -0800, Zhu Yanjun wrote:
>> Can you find anywhere else where mr->ibmr.page_size is assigned a
>> different value?
> Yes. ib_map_mr_sg() in drivers/infiniband/core/verbs.c sets the
> ib_mr's page_size to its caller's page_size argument before it calls
> the driver's map_mr_sg. For rxe that's mr->ibmr.page_size, and
> rxe_map_mr_sg() reads it back with mr_page_size(). rxe_map_mr_sg()
> accepts a page size smaller than PAGE_SIZE when PAGE_SIZE is a
> multiple of it.

In rxe, mr_page_size() always returns PAGE_SIZE and never changes.

As a result, these commits only add implementation complexity without

bringing any practical benefit to rxe. If you intend to support 
different page_size

values in rxe, patches implementing that feature would be very welcome.

 From my perspective, however, the current patch does not yet actually 
deliver that capability.

Thanks,

Yanjun Zhu

>
> One in-tree caller that passes 4 KiB is nvme_rdma_map_sg_fr() in
> drivers/nvme/host/rdma.c, which calls ib_map_mr_sg(..., SZ_4K). On a
> 64 KiB-page kernel that's a fast-reg MR with 4 KiB MR pages.
>
> This is from reading current mainline. I haven't run NVMe over RDMA
> on rxe; in my tests the 4 KiB MR page size was set by the test-only
> hook.

-- 
Best Regards,
Yanjun.Zhu

